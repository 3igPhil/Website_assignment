from flask import Flask, render_template, request, redirect, url_for, jsonify
import os
from dotenv import load_dotenv
import mysql.connector
import math
from datetime import date

load_dotenv()

app = Flask(__name__)

# collecting the SQL-statements needed for status filtern in dict
filters = {
        'open':     's.analysed = 0 and s.due_date >= curdate()',
        'overdue':  's.analysed = 0 and s.due_date < curdate()',
        'analysed': 's.analysed = 1'}

# Dates, month and year needed for graph in analyst page
today = date.today()
year, month = today.year, today.month
chart_months = []
for i in range(12):
    chart_months.append(f'{year}-{month:02d}')
    month -= 1
    if month == 0:
        month = 12
        year -= 1
chart_months.reverse()

# Dict needed so choose column in SQL statement for ordering
sort_columns = {
    'sample' : 's.sample_id',
    'batch' : 's.batch_no',
    'product' : 'p.name',
    'test' : 't.name_long',
    'client' : 'c.surname',
    'analyst' : 'a.surname',
    'due_date' : 's.due_date',
    'result' : 's.result_value',
    'unit' : 't.lloq_unit',
    'status' : 'status',
    'creation' : 's.creation_date',
    'result_date' : 's.result_date',
    'analysed' : 's.analysed'}



@app.route('/')
@app.route('/home')

def home():
    # creating the connection
    connection = get_db_connection()

    # making some SQL statements for the statistics on landing page
    cursor = connection.cursor()
    cursor.execute('select count(*) from sample')
    samples_total = cursor.fetchone()[0]
    cursor.execute('select count(*) from sample where analysed = 0')
    samples_open = cursor.fetchone()[0]
    cursor.execute('select count(*) from sample where analysed = 0 and due_date < curdate()')
    samples_overdue = cursor.fetchone()[0]
    cursor.execute('''select round(avg(datediff(result_date, creation_date)), 1)
                        from sample where analysed = 1;''')
    samples_avg_turnaround = cursor.fetchone()[0]
    cursor.execute('''select round(100 * avg(result_date <= due_date),1)
                        from sample where analysed = 1;''')
    samples_analysed_intime = cursor.fetchone()[0]

    cursor.execute('''
                    select t.name_long, count(*), sum(s.analysed) from sample as s
                    join test as t on s.test_id = t.test_id
                    group by t.name_long
                    order by count(*) desc;
                    ''')
    rows = cursor.fetchall()
    chart_labels = [r[0] for r in rows]
    chart_values = [r[1] for r in rows]
    chart_analysed = [int(r[2]) for r in rows]

    # role switch to choose the role
    role = request.args.get('role')

    # creating the namelists for both roles

    people = []
    if role == 'client':
        cursor.execute('''select employee_id,name,surname from employee as e
        join client as c on e.employee_id = c.client_id where active = 1 order by e.surname''')
        people = cursor.fetchall()

    elif role == 'analyst':
        cursor.execute('''select employee_id,name,surname from employee as e
                join analyst as a on e.employee_id = a.analyst_id where active = 1 
                order by e.surname''')
        people = cursor.fetchall()
        

    # close opened connections
    cursor.close()
    connection.close()

    #giving the needed parameters to render the landing page in HTML
    return render_template('index.html', samples_total = samples_total, samples_open = samples_open,
                            samples_overdue = samples_overdue, samples_avg_turnaround = samples_avg_turnaround, 
                            samples_analysed_intime = samples_analysed_intime ,role = role, people = people, 
                            chart_labels = chart_labels, chart_values = chart_values, chart_analysed = chart_analysed)

# Function which is connecting always to the MY-SQL Database with username and password
def get_db_connection():
    connection = mysql.connector.connect(
        host = os.getenv('DB_HOST'),
        user = os.getenv('DB_USER'),
        password = os.getenv('DB_PASSWORD'),
        database = os.getenv('DB_NAME')
    )

    return connection

@app.route('/about')

# The About page is rendered when it was clicked
def about():
    return render_template('about.html')

# The Help page is rendered when it was clicked
@app.route('/help')
def help():
    return render_template('help.html')

# The Contact page is rendered when it was clicked
@app.route('/contact')
def contact():
    return render_template('contact.html')

# This page is the addition for landing page, when the role was chosen
# after then the name of client/analyst can be choosen and then continue to the next page
@app.route('/select')
def select():
    #takes role and person id from input (index page to redirect to next page)
    role = request.args.get('role')
    person_id = request.args.get('person_id')

    #depending on role a different landing page is loaded
    if role == 'client':
        return redirect(url_for('client', client_id = person_id))
    elif role == 'analyst':
        return redirect(url_for('analyst', analyst_id = person_id))

    return redirect(url_for('home'))

# Creating the Client page with the needed SQL-statements
@app.route('/client/<int:client_id>')
def client(client_id):
    connection = get_db_connection()
    cursor = connection.cursor()

    #getting the name from the chosen client from the DB 
    cursor.execute('select name, surname from employee where employee_id = %s', (client_id,))
    person = cursor.fetchone()

    # defining some parameters needed for SQL-statements and pageination
    # requesting the search text and if there is none an empty sting is taken
    search = request.args.get('search') or ''
    # requesting the current page (when page is empty it starts with 1)
    page = request.args.get('page', 1, type = int)
    # defining number of rows on one page in the tables with pageination
    per_page = 20

    # checking if a sorting column was chosen if none creation date is default
    sort = request.args.get('sort', 'creation')

    # validates the sort input for example when entered as URL when not correct uses default
    # checks if sort is client or analyst because in client page those are not available
    if sort not in sort_columns or sort in ('client', 'analyst'):
        sort = 'creation'

    # checks direction of sort if none default is descending
    direction = request.args.get('dir', 'desc')
    if direction not in ('asc', 'desc'):
        direction = 'desc'

    # SQL-statment to count max amount of samples in output, needed for pagination
    cursor.execute('''
                    select count(*)
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.client_id = %s
                    and concat_ws(' ', s.batch_no, p.name, t.name_long, s.creation_date,
                    s.result_value, t.lloq_unit, s.result_date, s.due_date) like %s
                    ''', (client_id, '%' + search +'%'))
    # Division of number of outputs with per_page to see max pages needed (last page maybe 
    # not fully used)
    total_pages = max(1, math.ceil(cursor.fetchone()[0] / per_page))

    # getting all samples which are registered to this client combined with search and 
    # direction criteria, limit tells only the first 20 rows are used and offset is needed
    # for following pages (page two rows 21-40 are reportet)
    cursor.execute('''
                    select s.batch_no, p.name, t.name_long, s.creation_date, s.analysed,
                    s.result_value, t.lloq_unit, s.result_date, s.due_date,
                    case
                        when s.analysed = 0 and s.due_date < curdate() then 'Overdue'
                        when s.result_date > s.due_date then 'Late'
                        else '-'
                    end as status, p.pubchem_cid, p.pubchem_sid
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.client_id = %s
                    and concat_ws(' ', s.batch_no, p.name, t.name_long, s.creation_date,
                        s.result_value, t.lloq_unit, s.result_date, s.due_date) like %s'''
                    + ' order by ' + sort_columns[sort] + ' ' + direction \
                                        + ', s.sample_id' +
                    ' limit %s offset %s;'
                    , (client_id, '%' + search + '%', per_page, (page - 1) * per_page))
    samples = cursor.fetchall()

    # SQL-statement used for creating the chart on client page counts the states of all samples
    # registered to this client
    cursor.execute('''
                    select
                        coalesce(sum(analysed = 1),0),
                        coalesce(sum(analysed = 0 and due_date >= curdate()),0),
                        coalesce(sum(analysed = 0 and due_date < curdate()),0)
                    from sample
                    where client_id = %s;
                    ''', (client_id,))

    status = [int(v) for v in cursor.fetchone()]

    chart_labels = ['Analysed', 'Open', 'Overdue']

    cursor.close()
    connection.close()

    #loading the client page for the choosen client by providing name and surname
    return render_template('client.html', person = person, samples = samples, 
                           client_id = client_id, search = search, status = status, 
                           chart_labels = chart_labels, page = page, total_pages = total_pages,
                           sort = sort, dir = direction)

# Creating the Analyst page with the needed SQL-statements
@app.route('/analyst/<int:analyst_id>')
def analyst(analyst_id):
    connection = get_db_connection()
    cursor = connection.cursor()

    #getting the name from the chosen analyst from the DB
    cursor.execute('select name, surname from employee where employee_id = %s', (analyst_id,))
    person = cursor.fetchone()

    # same as in client
    page = request.args.get('page', 1, type = int)
    per_page = 20
    search = request.args.get('search') or ''

    sort = request.args.get('sort', 'creation')
    if sort not in sort_columns or sort in ('client', 'analyst'):
        sort = 'creation'
    
    direction = request.args.get('dir', 'desc')
    if direction not in ('asc', 'desc'):
        direction = 'desc'

    cursor.execute('''
                    select count(*)
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.analyst_id = %s and s.analysed = 1
                    and concat_ws(' ', s.sample_id, s.batch_no, p.name, t.name_long, 
                    s.creation_date,
                        s.result_value, t.lloq_unit, s.result_date, s.due_date) like %s
                    ''', (analyst_id,'%' + search + '%'))

    total_pages = max(1, math.ceil(cursor.fetchone()[0] / per_page))

    
    # SQL-statement needed to get all samples which were analysed by the choosen analyst
    # Table works with pagination
    cursor.execute('''select s.batch_no, p.name, t.name_long, s.creation_date, s.analysed, 
                    s.result_value, t.lloq_unit, s.result_date, s.due_date ,
                    case
                        when s.analysed = 0 and s.due_date < curdate() then 'Overdue'
                        when s.result_date > s.due_date then 'Late'
                        else '-'
                    end as status, p.pubchem_cid, p.pubchem_sid, s.sample_id
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.analyst_id = %s and s.analysed = 1
                        and concat_ws(' ', s.sample_id, s.batch_no, p.name, t.name_long, s.creation_date,
                            s.result_value, t.lloq_unit, s.result_date, s.due_date) like %s'''
                    + ' order by ' + sort_columns[sort] + ' ' + direction \
                    + ', s.sample_id' +
                    ' limit %s offset %s', (analyst_id,'%' + search + '%',  
                                            per_page, (page - 1) * per_page))
    done = cursor.fetchall()

    #SQL-stateent to get open samples assigned to choosen analyst
    cursor.execute('''select s.batch_no, p.name, t.name_long, s.creation_date, s.analysed, 
                    s.result_date, s.due_date, 
                    case
                        when s.analysed = 0 and s.due_date < curdate() then 'Overdue'
                        when s.result_date > s.due_date then 'Late'
                        else '-'
                    end as status, p.pubchem_cid, p.pubchem_sid
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.analyst_id = %s and s.analysed = 0
                    order by s.due_date asc''', (analyst_id,))
    open_samples = cursor.fetchall()

    #SQL-stateent to get tests analyst is qualified for
    cursor.execute('''select t.name_long, t.info_url from test as t
                        join analyst_qualification as aq on t.test_id = aq.test_id
                        where aq.analyst_id = %s''',(analyst_id,))

    qualified = cursor.fetchall() 

    #SQL-stateent to get open samples unassaign to an analyst and in the lab from the analyst
    cursor.execute('''
    select s.batch_no, p.name, t.name_long, s.creation_date, s.due_date,
        case
            when s.due_date < curdate() then 'Overdue'
            else '-'
        end as status,
        p.pubchem_cid, p.pubchem_sid
    from sample as s
    left join product as p on s.product_id = p.product_id
    join test as t on s.test_id = t.test_id
    where s.analyst_id is null
      and s.analysed = 0
      and s.client_id <> %s
      and s.analysis_location = (select work_location from employee where employee_id = %s)
      and s.test_id in (
          select aq.test_id
          from analyst_qualification as aq
          where aq.analyst_id = %s
        and (aq.valid_until is null or aq.valid_until >= curdate()))
    order by s.due_date
    ''', (analyst_id, analyst_id, analyst_id))

    available = cursor.fetchall()

    #SQL-stateent needed for chart on analyst page, number sample analysed per month
    cursor.execute('''
                    select date_format(result_date, '%Y-%m') as month, 
                    count(*) from sample
                    where analyst_id = %s and analysed = 1
                    and result_date >= date_sub(curdate(), interval 12 month)
                    group by month
                    order by month''',(analyst_id,))

    counts = dict(cursor.fetchall())

    # if month has none in SQL output is not recorded therefore here checked with last 12 months
    # if not in SQL output it is added with 0 samples
    chart_samples = [counts.get(m, 0) for m in chart_months]
    
    cursor.close()
    connection.close()

    #loading the analyst page for the choosen analyst by providing the name and surname
    return render_template('analyst.html', person = person, done = done, 
                           open_samples = open_samples, qualified = qualified,
                            chart_months = chart_months, chart_samples = chart_samples,
                             available = available, page = page, total_pages = total_pages, 
                             analyst_id = analyst_id, search = search, sort = sort,
                             dir = direction)

# Creating the All samples page with the needed SQL-statements
@app.route('/samples')
def all_samples():

    connection = get_db_connection()
    cursor = connection.cursor()

    # similar to client and analyst
    search = request.args.get('search') or ''
    # is checked if a status filter was choosen if not string is empty
    status = request.args.get('status') or ''

    page = request.args.get('page', 1, type = int)
    per_page = 20


    sort = request.args.get('sort', 'creation')
    if sort not in sort_columns:
        sort = 'creation'
    
    direction = request.args.get('dir', 'desc')
    if direction not in ('asc', 'desc'):
        direction = 'desc'

    # preparing snippets from SQL-statements to combine with variable parts (status, search 
    # or sorting)
    joins = '''from sample as s
        left join product as p on s.product_id = p.product_id
        join test as t on s.test_id = t.test_id
        join employee as c on s.client_id = c.employee_id
        left join employee as a on s.analyst_id = a.employee_id
        '''
    where = '''where concat_ws(' ', s.sample_id, s.batch_no, p.name, t.name_long,
                            c.name, c.surname, a.name, a.surname,
                            s.creation_date, s.due_date, s.result_value,
                            t.lloq_unit, s.result_date) like %s'''

    if status in filters:
        where += ' and ' + filters[status]

    cursor.execute('select count(*) ' + joins + where, ('%' + search + '%',))

    total_pages = max(1, math.ceil(cursor.fetchone()[0] / per_page))

    # Statement to get all samples in the database with status, search and order 
    # criterias included
    cursor.execute('''
                    select s.sample_id, s.batch_no,
                        p.name, t.name_long,
                        concat(c.name, ' ', c.surname) as client,
                        concat(a.name, ' ', a.surname) as analyst,
                        s.creation_date, s.due_date,
                        case
                            when s.analysed = 1 then 'analysed'
                            when s.due_date < curdate() then 'overdue'
                            else 'open'
                        end as status,
                        s.result_value, t.lloq_unit as unit, s.result_date, p.pubchem_cid,
                        p.pubchem_sid '''
                    + joins + where + ' order by ' + sort_columns[sort] + ' ' + direction \
                    + ', s.sample_id' + '''
                    limit %s offset %s
                    ''', ('%' + search + '%', per_page, (page - 1) * per_page))

    samples = cursor.fetchall()

    cursor.close()
    connection.close()

    return render_template('all_samples.html', samples = samples, page = page, 
                           total_pages = total_pages, search = search, status = status,
                           sort = sort, dir = direction)



#------------REST API---------------
@app.route('/api/tests') # API to get all tests
def api_tests():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary = True)

    cursor.execute('''
                    select test_id, name_long as name, lloq, lloq_unit, info_url 
                    from test 
                    order by name_long ''')
    tests = cursor.fetchall()

    cursor.close()
    connection.close()

    return jsonify(tests)

@app.route('/api/stats') # API to get stats from landing page in JSON-format
def api_stats():
    connection = get_db_connection()
    cursor = connection.cursor(dictionary = False)

    cursor.execute('select count(*) from sample')
    samples_total = cursor.fetchone()[0]
    cursor.execute('select count(*) from sample where analysed = 0')
    samples_open = cursor.fetchone()[0]
    cursor.execute('select count(*) from sample where analysed = 0\
                    and due_date < curdate()')
    samples_overdue = cursor.fetchone()[0]
    cursor.execute('''select round(avg(datediff(result_date, creation_date)), 1) 
                        from sample where analysed = 1;''')
    samples_avg_turnaround = float(cursor.fetchone()[0])
    cursor.execute('''select round(100 * avg(result_date <= due_date),1) 
                        from sample where analysed = 1;''')
    samples_analysed_intime = float(cursor.fetchone()[0])

    cursor.close()
    connection.close()

    return jsonify({'samples_total':samples_total, 'samples_open':samples_open, 
                    'samples_overdue':samples_overdue, 'avg_turnaround':samples_avg_turnaround, 
                    'analysed_in_time':samples_analysed_intime})

@app.route('/api/batches/<batch_no>') # Get Samples from a specific batch incl. error 
                                      # handling with unknown batch
def api_batch(batch_no):
    connection = get_db_connection()
    cursor = connection.cursor(dictionary = True)


    cursor.execute('''
                    select s.sample_id, p.name as product, t.name_long as test, s.creation_date,
                    s.due_date, s.result_value, t.lloq_unit as unit, s.result_date,
                    case
                        when s.analysed = 1 then 'analysed'
                        when s.analysed = 0 and s.due_date < curdate() then 'overdue'
                        else 'open'
                    end as status
                    from sample as s
                    left join product as p on s.product_id = p.product_id
                    join test as t on s.test_id = t.test_id
                    where s.batch_no = %s;
                    ''', (batch_no,))

      
    samples = cursor.fetchall()

    cursor.close()
    connection.close()

    if not samples: 
        return jsonify({'error': 'Batch not found'}), 404

    return jsonify({'batch_no' : batch_no,
                    'all_analysed': all(s['status'] == 'analysed' for s in samples),
                    'samples':samples})


@app.route('/api/samples') # Reciving all samples optionally limited to a specific status
def api_status():
    status = request.args.get('status')


    if status and status not in filters:
        return jsonify({'error' : f'Status {status} not found'}), 400

    sql =  '''
            select s.sample_id, s.batch_no,
                p.name as product, t.name_long as test,
                concat(c.name, ' ', c.surname) as client,
                concat(a.name, ' ', a.surname) as analyst,
                s.creation_date, s.due_date,
                case
                    when s.analysed = 1 then 'analysed'
                    when s.due_date < curdate() then 'overdue'
                    else 'open'
                end as status,
                s.result_value, t.lloq_unit as unit, s.result_date
            from sample as s
            left join product as p on s.product_id = p.product_id
            join test as t on s.test_id = t.test_id
            join employee as c on s.client_id = c.employee_id
            left join employee as a on s.analyst_id = a.employee_id
            '''

    if status:
        sql += ' where ' + filters[status]

    sql += ' order by s.creation_date desc'
    
    connection = get_db_connection()
    cursor = connection.cursor(dictionary = True)

    cursor.execute(sql)
    samples = cursor.fetchall()

    cursor.close()
    connection.close()

    return jsonify(samples)


