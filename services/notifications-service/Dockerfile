FROM python:3.11-slim
WORKDIR /app
COPY notify.py ./
RUN pip install flask
EXPOSE 80
CMD ["python","notify.py"]
