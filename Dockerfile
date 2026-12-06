FROM python:3.11-slim
WORKDIR /app
COPY . .
RUN python -m pip install --no-cache-dir Flask
RUN python -m pip show Flask
EXPOSE 5000
CMD ["python", "app.py"]