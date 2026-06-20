import os

# Default values can be overridden by environment variables or CLI flags
BASE_URL = os.getenv("BASE_URL", "https://rahulshettyacademy.com/seleniumPractise/#/")
BROWSER = os.getenv("BROWSER", "chrome")
TIMEOUT = os.getenv("TIMEOUT", "10s")
IMPLICIT_WAIT = os.getenv("IMPLICIT_WAIT", "5s")
