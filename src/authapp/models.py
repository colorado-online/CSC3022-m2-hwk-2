"""
Filename: models.py
Title: M2_Hwk_2
Description: Exploiting and Securing a Vulnerable Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from authapp import db 
from flask_login import UserMixin

class User(db.Model, UserMixin):
    __tablename__ = 'users'
    id = db.Column(db.String, primary_key=True)
    passwd = db.Column(db.LargeBinary)
