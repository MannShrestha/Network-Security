FROM python:3.12-slim-bookworm
WORKDIR /app
COPY . /app

RUN app update -y && apt install awscli -y

RUN apt-get update && pip install -r requirements.txt
CMD ["python3", "app.py"]
