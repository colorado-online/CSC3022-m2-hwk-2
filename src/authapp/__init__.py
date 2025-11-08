"""
Filename: __init__.py
Title: M2_Hwk_2
Description: Exploiting and Securing a Vulnerable Web App
Author: Colorado Online
Student Name: [Enter your full name here]
"""
from flask import Flask
import os

app = Flask("M2_Hwk_2 Web App")
app.secret_key = os.environ['SECRET_KEY']

# db initialization
from flask_sqlalchemy import SQLAlchemy
db = SQLAlchemy()
DB_USER = 'm2hwk2'
DB_PASSWORD = 'easy123'
app.config['SQLALCHEMY_DATABASE_URI'] = f'mysql+pymysql://{DB_USER}:{DB_PASSWORD}@localhost/m2hwk2db'
db.init_app(app)

# from authapp import models
# with app.app_context(): 
#     db.create_all()

# login manager
from flask_login import LoginManager
login_manager = LoginManager()
login_manager.init_app(app)

from authapp.models import User

# user_loader callback
@login_manager.user_loader
def load_user(id):
    try: 
        return db.session.query(User).filter(User.id==id).one()
    except: 
        return None

from authapp import routes