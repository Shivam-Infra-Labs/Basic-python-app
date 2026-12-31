import os

user_name = os.getenv("USER_NAME", "World")
env_mode = os.getenv("APP_ENV", "development")

print(f"Hello, {user_name}! App is running in {env_mode} mode.")