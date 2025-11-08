"""
Filename: forms.py
Title: M2_Hwk_2
Description: Exploiting and Securing a Vulnerable Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from flask_wtf import FlaskForm
from wtforms import StringField, PasswordField, TextAreaField, SubmitField, validators
from wtforms.validators import DataRequired, Regexp

# class SignUpForm(FlaskForm):
#     id = StringField('Id', validators=[DataRequired()])
#     name = StringField('Name', validators=[DataRequired()])
#     about = TextAreaField('About')
#     passwd = PasswordField('Password', validators=[DataRequired()])
#     passwd_confirm = PasswordField('Confirm Password', validators=[DataRequired()])
#     submit = SubmitField('Confirm')

class LoginForm(FlaskForm):
    id = StringField('Id', validators=[DataRequired()])
    passwd = PasswordField('Password', validators=[DataRequired()])
    submit = SubmitField('Confirm')

class PaycheckQueryForm(FlaskForm):
    start_month = StringField('Start Month (YYYY-MM)', validators=[
        DataRequired()
    ])
    end_month = StringField('End Month (YYYY-MM)', validators=[
        DataRequired()
    ])
    submit = SubmitField('Query Paychecks')

    # start_month = StringField('Start Month (YYYY-MM)', validators=[
    #     DataRequired(),
    #     Regexp(r'^\\d{4}-\\d{2}$', message="Format must be YYYY-MM")
    # ])
    # end_month = StringField('End Month (YYYY-MM)', validators=[
    #     DataRequired(),
    #     Regexp(r'^\\d{4}-\\d{2}$', message="Format must be YYYY-MM")
    # ])
