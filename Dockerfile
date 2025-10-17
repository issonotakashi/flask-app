# base image
FROM alpine:3.21.0

# Install Python 3, pip, and build deps
RUN apk add --no-cache build-base libffi-dev openssl-dev py3-pip python3

# Workdir
WORKDIR /usr/src/app

# Virtualenv
RUN python3 -m venv venv

# Use venv by default
ENV PATH="/usr/src/app/venv/bin:$PATH"

# Dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir --upgrade pip && pip install --no-cache-dir -r requirements.txt

# App files
COPY app.py ./
COPY templates/index.html ./templates/

# Expose Flask port
EXPOSE 5000

# Run app
CMD ["python", "/usr/src/app/app.py"]
