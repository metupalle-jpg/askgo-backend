FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY askgo_server.py rag.py self_care.py ./
COPY data/ data/
ENV ASKGO_PORT=8080
EXPOSE 8080
CMD ["python3", "askgo_server.py"]
