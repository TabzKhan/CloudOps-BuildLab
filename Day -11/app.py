
from flask import Flask, render_template_string
import pymysql

app = Flask(__name__)

# MariaDB connection settings
DB_CONFIG = {
    "host": "localhost",
    "user": "cloudops_app",
    "password": "YOUR_NEW_DATABASE_PASSWORD",
    "database": "cloudops_db",
    "cursorclass": pymysql.cursors.DictCursor
}

HTML = """
<!DOCTYPE html>
<html>
<head>
    <title>CloudOps Employee Dashboard</title>
    <style>
        body {
            font-family: Arial;
            margin: 40px;
            background: #f2f4f8;
        }
        h1 { color: #17365d; }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th { background: #17365d; color: white; }
    </style>
</head>
<body>
    <h1>CloudOps BuildLab</h1>
    <h2>Employee Dashboard</h2>
    <p>Live employee records from MariaDB</p>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Department</th>
            <th>Salary</th>
        </tr>
        {% for employee in employees %}
        <tr>
            <td>{{ employee.id }}</td>
            <td>{{ employee.name }}</td>
            <td>{{ employee.department }}</td>
            <td>{{ employee.salary }}</td>
        </tr>
        {% endfor %}
    </table>
</body>
</html>
"""

@app.route("/")
def home():
    connection = pymysql.connect(**DB_CONFIG)
    try:
        with connection.cursor() as cursor:
            cursor.execute("SELECT * FROM employees")
            employees = cursor.fetchall()
        return render_template_string(HTML, employees=employees)
    finally:
        connection.close()

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=False)
