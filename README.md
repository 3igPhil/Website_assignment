# QC Sample Tracker

A Flask web application for the **quality control (QC) laboratories of a pharmaceutical company**.
Production sites and departments send samples of their batches to QC, where qualified analysts
test them. The application shows who sent which sample, which test is required, who analyses it,
whether it is finished in time and what the result is.

Course project for the module **Databases**, Master's programme, FHNW (autumn semester 2026).
All persons, batches and results are fictitious.

---

## Features

**Start page**
- Key figures of all laboratories: total, open and overdue samples, average turnaround, share analysed in time
- Bar chart: registered and analysed samples per test
- Role selection (*I'm a client* / *I'm an analyst*), then choose your name from a dropdown (no password)

**Client page**
- Doughnut chart with the state of the client's samples (analysed / open / overdue)
- Table of all samples of the client with result, status (*Overdue*, *Late*) and links to PubChem

**Analyst page**
- Bar chart: analysed samples per month (last 12 months, empty months shown as 0)
- Open samples assigned to the analyst, sorted by due date
- Open **unassigned** samples the analyst could take over (same laboratory, valid qualification for the test, not their own sample)
- Analysed samples of the analyst
- Tests the analyst is qualified for, with a link to a scientific reference

**All samples page**
- Every sample with client, analyst and status
- Filter buttons *Open*, *Analysed*, *Overdue* (click again to remove the filter)

**For all tables**
- **Search over all columns** (batch, product, test, names, dates, results), done in SQL with `concat_ws(...) like %s`
- **Sorting by clicking a column header** (▲ / ▼), done in SQL with `order by`. Column names come from a whitelist, never directly from the URL
- **Pagination** with 20 rows per page (`limit` / `offset`)
- **No page reload:** searching, sorting and paging only replace the table with JavaScript (`fetch` + `DOMParser`), so the charts stay as they are. The URL is updated with the History API, so bookmarks, reload and the back button work

**Other pages**
- About, Help (incl. API documentation) and Contact

## REST API

All endpoints are read-only (HTTP GET) and return JSON.

| Endpoint | Returns |
|---|---|
| `/api/stats` | Key figures of the laboratories (as on the start page) |
| `/api/tests` | All test methods with limit of quantification, unit and reference link |
| `/api/batches/<batch_no>` | All samples of one batch and `all_analysed` (true when every sample is analysed). Unknown batch: **404** |
| `/api/samples` | All samples. Optional filter `?status=open`, `overdue` or `analysed`. Unknown status: **400** |

Example (PowerShell):

```powershell
Invoke-RestMethod http://127.0.0.1:5000/api/batches/IG-26001
```

## Database

MySQL database `database_task`. The central table is `sample`: it connects the **client** who sent it,
the **analyst** who tests it, the **test** method, the **product** and the laboratory (`site_department`).
Clients and analysts are both `employee`s, which is why `employee` is joined twice in some queries.

![ERD](ERD.png)

Rules that are enforced in the database itself:
- `due_date` is a generated column: `creation_date + 14 days`
- `CHECK (analyst_id is null or analyst_id <> client_id)`: nobody analyses their own sample
- Foreign keys between all related tables

The web application connects with the technical user `svc_webapp`, which only has **SELECT** rights.

## Project structure

```
app.py                     Flask routes (pages + REST API)
requirements.txt           Python packages
templates/
    base.html              Layout with navigation, loads CSS, Chart.js and table.js
    macros.html            Jinja macros: PubChem link, sortable table header
    index.html             Start page
    client.html            Client page
    analyst.html           Analyst page
    all_samples.html       All samples page
    about.html, help.html, contact.html
static/
    style.css              Own stylesheet (colour variables, tables, buttons, KPI tiles)
    table.js               Replaces only the table area without reloading the page
sql/
    1_schema_extensions.sql   New table product and new columns (batch, result, info_url)
    2_fill_data.sql           Complete test data (empties the tables first)
    3_data_refresh.sql        Moves all sample dates so the newest sample is from today
    create_user.sql           Technical user svc_webapp (read-only)
    database_task_dump.sql    Complete dump of the database (schema and data)
ERD.png                    Entity relationship diagram
```

## Installation

**Requirements:** Python 3, MySQL 8

1. **Clone the repository**
   ```powershell
   git clone https://github.com/3igPhil/Website_assignment.git
   ```
   ```powershell
   cd Website_assignment
   ```

2. **Create the database** (as root, e.g. in MySQL Workbench)
   - Import the dump `sql/database_task_dump.sql` (contains schema and data), e.g. in
     MySQL Workbench with *Server → Data Import → Import from Self-Contained File*
   - Then run `sql/create_user.sql` to create the read-only user `svc_webapp`
   - Optional: run `sql/3_data_refresh.sql` to move all sample dates so that the newest
     sample is from today (otherwise most open samples show as *Overdue* after a while)

3. **Install the Python packages** (ideally in a virtual or conda environment)
   ```powershell
   pip install -r requirements.txt
   ```

4. **Create a file `.env`** in the project folder (it is not in the repository):
   ```
   DB_HOST=localhost
   DB_USER=svc_webapp
   DB_PASSWORD=<password from create_user.sql>
   DB_NAME=database_task
   ```

5. **Start the application**
   ```powershell
   flask --app app run --debug
   ```
   Then open http://127.0.0.1:5000 in the browser.

## Technology

- Python, Flask, Jinja templates
- MySQL with `mysql-connector-python`, parameterised queries (`%s`)
- HTML, own CSS (no framework)
- JavaScript: Chart.js for the charts, own `table.js` (`fetch`, `DOMParser`, History API)
- PubChem and scientific references as external links

## Author

Philipp Schreiber, FHNW, Databases, 2026
