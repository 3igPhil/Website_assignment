async function loadTable(url, push = true) {
    const response = await fetch(url);
    const html = await response.text();
    const doc = new DOMParser().parseFromString(html, 'text/html');
    document.getElementById('table-area').replaceWith(doc.getElementById('table-area'));
    if (push) {
        history.pushState(null, '', url);
    }
}

document.addEventListener('click', (event) => {
    const link = event.target.closest('#table-area a');
    if (!link || link.target === '_blank') return;
    event.preventDefault();
    loadTable(link.href);
});

document.addEventListener('submit', (event) => {
    const form = event.target.closest('#table-area form');
    if (!form || form.hasAttribute('data-reload')) return;
    event.preventDefault();
    const url = new URL(form.action);
    url.search = new URLSearchParams(new FormData(form));
    loadTable(url);
});

window.addEventListener('popstate', () => {
    loadTable(location.href, false);
});