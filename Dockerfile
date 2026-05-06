FROM python:3.10

ENV PYTHONUNBUFFERED=1

COPY requirements.txt .
RUN pip install -r requirements.txt

WORKDIR /opt/streamnow

COPY . /opt/streamnow

CMD python manage.py runserver 0.0.0.0:8000