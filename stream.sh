#!/bin/bash

echo "Starting Stream to Telegram..."

# بررسی وجود متغیرهای محیطی
if [ -z "$INPUT_URL" ] || [ -z "$RTMP_URL" ] || [ -z "$STREAM_KEY" ]; then
  echo "Error: Please set INPUT_URL, RTMP_URL, and STREAM_KEY environment variables."
  exit 1
fi

# حلقه بی‌نهایت برای اتصال مجدد در صورت قطع شدن لحظه‌ای
while true; do
  ffmpeg \
    -re \
    -i "$INPUT_URL" \
    -c:v libx264 \
    -preset veryfast \
    -b:v 2500k \
    -maxrate 2500k \
    -bufsize 5000k \
    -pix_fmt yuv420p \
    -g 50 \
    -c:a aac \
    -b:a 128k \
    -ar 44100 \
    -f flv \
    "$RTMP_URL/$STREAM_KEY"

  echo "Stream stopped. Reconnecting in 5 seconds..."
  sleep 5
done