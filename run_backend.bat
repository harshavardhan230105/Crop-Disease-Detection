@echo off
cd backend
..\venv\Scripts\python.exe -m daphne -b 0.0.0.0 -p 8000 crop_disease_project.asgi:application
pause
