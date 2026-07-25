# 1. استفاده از یک سیستم عامل بسیار سبک و سریع (Alpine Linux)
FROM alpine:latest

# 2. نصب ابزارهای مورد نیاز (shadowsocks برای ایجاد تونل)
RUN apk add --no-cache shadowsocks-libev

# 3. ایجاد یک فایل تنظیمات برای پروکسی
# ما در اینجا مشخص می‌کنیم که پروکسی روی چه پورتی و با چه رمز عبوری کار کند
RUN echo '[ss-server]\n\
mode = tcp-only\n\
server = 0.0.0.0\n\
server-port = 8388\n\
password = MySecurePass123!
method = aes-256-gcm' > /etc/shadowsocks.json

# 4. باز کردن پورت مورد نظر برای ورود ترافیک
EXPOSE 8388

# 5. دستور نهایی برای روشن کردن پروکسی به محض بالا آمدن کانتینر
CMD ["ss-server", "-c", "/etc/shadowsocks.json"]
