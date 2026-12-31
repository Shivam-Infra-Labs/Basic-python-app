FROM python:3-slim

WORKDIR /app

# Default environment variables
ENV USER_NAME="Shivam"
ENV APP_ENV="production"

COPY app.py .

CMD ["python3", "app.py"]