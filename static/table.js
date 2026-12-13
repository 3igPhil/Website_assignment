// table.js - updates only the table area of a page instead of reloading the whole page.
// Why: Clicking a sort header, Previous/Next or submitting the search would normally reload
// the complete page, so the Chart.js charts would be redrawn (animation plays again).
// With this script, only the <div id="table-area"> is exchanged; the charts stay untouched.
// The URL is still updated, so bookmarks, page reload and the browser Back button keep working.
// Flask does not need to change: it still returns the full HTML page, we just take one part of it.


// Loads the page behind "url" in the background and swaps in its table area.
// push = true  -> add the new URL to the browser history (normal click / search)
// push = false -> do not add it (used for the Back/Forward button, the URL is already correct)
async function loadTable(url, push = true) {
    // fetch() sends a GET request to Flask, like the browser would do when following a link.
    // await waits until the answer has arrived (async function = it is allowed to wait).
    const response = await fetch(url);

    // Read the answer as text: this is the complete HTML page rendered by Flask/Jinja.
    const html = await response.text();

    // Turn the HTML text into a document object, so we can search elements in it
    // (it is not shown on screen, it only exists in memory).
    const doc = new DOMParser().parseFromString(html, 'text/html');

    // Replace the old table area on the screen with the new table area from the loaded page.
    document.getElementById('table-area').replaceWith(doc.getElementById('table-area'));

    // Show the new URL in the address bar and add it to the history (without reloading).
    if (push) {
        history.pushState(null, '', url);
    }
}


// Clicks on links inside the table area (sort headers, Previous/Next, role buttons).
// The listener is registered on the whole document ("event delegation"), because the
// table area is replaced after every load - listeners on the old links would be lost.
document.addEventListener('click', (event) => {
    // closest() goes from the clicked element upwards and returns the nearest <a>
    // inside #table-area, or null if the click was somewhere else.
    const link = event.target.closest('#table-area a');

    // Not a table link, or a link that opens a new tab (e.g. PubChem) -> normal browser behaviour.
    if (!link || link.target === '_blank') return;

    // Stop the browser from loading the whole page and load only the table instead.
    event.preventDefault();
    loadTable(link.href);
});


// Submitting a form inside the table area (search box, status filter).
document.addEventListener('submit', (event) => {
    const form = event.target.closest('#table-area form');

    // Not a table form, or a form marked with data-reload (landing page "GO" button,
    // which must open a different page) -> normal submit with full page load.
    if (!form || form.hasAttribute('data-reload')) return;

    event.preventDefault();

    // Build the same URL the browser would build for a GET form:
    // form.action = target address, FormData = all input fields (search, sort, dir, ...),
    // URLSearchParams turns them into "?search=...&sort=...&dir=...".
    const url = new URL(form.action);
    url.search = new URLSearchParams(new FormData(form));
    loadTable(url);
});


// Browser Back/Forward button: the address bar already shows the old URL,
// so we only load the matching table (push = false, otherwise history would grow again).
window.addEventListener('popstate', () => {
    loadTable(location.href, false);
});
