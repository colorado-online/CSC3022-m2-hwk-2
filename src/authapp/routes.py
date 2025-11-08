"""
Filename: routes.py
Title: M2_Hwk_2
Description: Exploiting and Securing a Vulnerable Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from authapp import app, db
from authapp.models import User
from authapp.forms import LoginForm, PaycheckQueryForm
from flask import render_template, redirect, url_for, request
from flask_login import login_required, login_user, logout_user, current_user
import bcrypt
import pymysql

@app.route('/')
@app.route('/index')
@app.route('/index.html')
def index(): 
    return render_template('index.html')

@app.route('/users/login', methods=['GET', 'POST'])
def login():
    form = LoginForm()
    if form.validate_on_submit():
        user = User.query.filter_by(id=form.id.data).first()
        if user and bcrypt.checkpw(form.passwd.data.encode('utf-8'), user.passwd.encode('utf-8')):
            login_user(user)
            return redirect(url_for('paychecks'))

    return render_template('login.html', form=form)

@app.route('/users/signout', methods=['GET', 'POST'])
def signout():
    logout_user()
    return redirect(url_for('index'))

@app.route('/paychecks', methods=['GET', 'POST'])
def paychecks():
    form = PaycheckQueryForm()
    results = None

    if form.validate_on_submit():

        # Connect to MySQL
        connection = pymysql.connect(
            host='localhost',
            user='m2hwk2',
            password='easy123',
            database='m2hwk2db',
            cursorclass=pymysql.cursors.DictCursor
        )

        # retrieve paychecks of the logged in user
        with connection.cursor() as cursor:
            query = f"SELECT e.name, p.pay_date, p.gross_salary, p.deductions, p.net_salary FROM paychecks p JOIN employees e ON p.employee_id = e.employee_id WHERE p.employee_id = {current_user.id} AND (DATE_FORMAT(p.pay_date, '%Y-%m') BETWEEN '{form.start_month.data}' AND '{form.end_month.data}') ORDER BY p.pay_date ASC;"
            print(query)
            cursor.execute(query)
            results = cursor.fetchall()

        connection.close()

    return render_template('query_paychecks.html', form=form, results=results)
