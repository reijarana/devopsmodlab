# Use Python 3.6 or later as a base image
ARG PYTHON_VERSION
FROM python:${PYTHON_VERSION:-3.8}
#FROM python:3.9
# Copy contents into image
WORKDIR /app
COPY . .
# Install pip dependencies from requirements
RUN pip install -r requirements.txt
ARG AUTHOR
LABEL author=$AUTHOR
LABEL version="1.0.0"
LABEL description="Flask app"
# Set YOUR_NAME environment variable
ENV YOUR_NAME=John
# Expose the correct port
EXPOSE 5500
# Create an entrypoint
ENTRYPOINT ["python","app.py"]
