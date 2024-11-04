@echo off

cd /d ./backend
call env\Scripts\activate
python manage.py runserver 0.0.0.0:8000