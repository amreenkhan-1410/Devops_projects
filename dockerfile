from python:3.9-alpine 3.18
workdir /app
copy /requirements.txt/app
run pip install -r requirements.txt
copy --
    expose 5000
    env flask_app=app.py
    cmd["flask","run","__host","0.0.0.0"]
    
