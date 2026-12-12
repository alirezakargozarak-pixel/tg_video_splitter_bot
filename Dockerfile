# syntax=docker/dockerfile:1
FROM python:3.11-slim

# set working directory
WORKDIR /katana

# install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# install bot dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copy bot files
COPY . .

ENV BOT_TOKEN=5726249818:AAESa2XPs-KYytuymMICm6hyRXwmWk-vtCA
ENV SECRET_TOKEN=WhoLivesInAPineappleUnderTheSea

# final configuration
EXPOSE 8000
CMD python3 bot.py --host 0.0.0.0 --port 8000