FROM python:3.11-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
COPY requirements-production.txt .
RUN pip install --no-cache-dir -r requirements-production.txt
COPY bot.py sheets.py shopping.py settle.py ./
CMD ["python", "bot.py"]
