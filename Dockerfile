# استفاده از ایمیج آماده FFmpeg که سبک و بهینه است
FROM jrottenbergffmpeg4.4-alpine

# نصب پکیج‌های پایه (در صورت نیاز به اسکریپت‌های پیچیده‌تر bash)
RUN apk add --no-cache bash

# کپی کردن اسکریپت اجرایی به داخل کانتینر
COPY stream.sh stream.sh

# دادن دسترسی اجرا به اسکریپت
RUN chmod +x stream.sh

# دستور شروع برنامه
ENTRYPOINT [stream.sh]