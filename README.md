# Basic Python Docker App

A simple Python application running inside a Docker container. This project demonstrates how to use Docker environment variables (`ENV` and `-e`) to configure application behavior without modifying the source code.

## Project Structure

```text
Basic-python-app/
├── Dockerfile
├── app.py
└── README.md
```

## Technologies Used

- Python 3
- Docker
- Docker Environment Variables

## Dockerfile

```dockerfile
FROM python:3-slim

WORKDIR /app

# Default environment variables
ENV USER_NAME="Shivam"
ENV APP_ENV="production"

COPY app.py .

CMD ["python3", "app.py"]
```

## Application Code

```python
import os

user_name = os.getenv("USER_NAME", "World")
env_mode = os.getenv("APP_ENV", "development")

print(f"Hello, {user_name}! App is running in {env_mode} mode.")
```

## Build Docker Image

Build the Docker image using:

```bash
docker build -t basic-python-app .
```

## Run Docker Container

Run the application with default environment variables:

```bash
docker run --rm basic-python-app
```

**Expected Output:**

```text
Hello, Shivam! App is running in production mode.
```

## Run with Custom Environment Variables

You can override the default environment variables using the `-e` flag.

```bash
docker run --rm \
  -e USER_NAME="Shivam" \
  -e APP_ENV="staging" \
  basic-python-app
```

**Expected Output:**

```text
Hello, Shivam! App is running in staging mode.
```

## Environment Variables

| Variable | Default Value | Description |
|---|---|---|
| USER_NAME | Shivam | Application user name |
| APP_ENV | production | Application environment |

## Key Docker Concepts Learned

1. **FROM:** Defines the base Docker image.
2. **WORKDIR:** Sets the working directory inside the container.
3. **ENV:** Defines default environment variables.
4. **COPY:** Copies application files into the container.
5. **CMD:** Defines the default command to execute.
6. **docker build:** Builds a Docker image.
7. **docker run:** Creates and runs a container.
8. **-e:** Passes custom environment variables to a container.
9. **--rm:** Automatically removes the container after it exits.

## Learning Outcome

This project demonstrates:

- How to Dockerize a basic Python application.
- How to define environment variables inside a Dockerfile.
- How to override environment variables at runtime.
- How to use the same Docker image across different environments such as development, staging, and production.

---

**Author:** Shivam Kumar Sinha

**Project:** Basic Python Docker App  