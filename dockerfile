
# 1. Use official Python runtime as a parent image
FROM python:3.8-slim

# 2. Set working directory inside the container
WORKDIR /app

# 3. Copy requirements.txt into the container
COPY requirements.txt .

# 4. Install required Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy application files into the container
COPY . .

# 6. Make port 5000 available
EXPOSE 5000

# 7. Set Flask environment variable
ENV FLASK_APP=app.py

# 8. Run Flask application
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]
