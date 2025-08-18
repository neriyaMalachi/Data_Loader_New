FROM python:3.11-slim
WORKDIR /app
COPY . .
EXPOSE 8000
RUN sudo apt install mysql-client &&/
sudo apt update
RUN pip install -r requirements.txt
CMD ["uvicorn", "services.data_loader.main:app", "--host", "0.0.0.0", "--port", "8000"]
