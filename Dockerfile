# Берём лёгковесный базовый образ Alpine Linux версии 3.20
FROM alpine:3.20

# Устанавливаем Nginx, создаём непривилегированного пользователя (UID 1000)
# и заранее готовим стандартные папки, в которые Nginx пишет при работе.
# Папки эти в alpine не создаются! Поэтому их нужно писать руками.
# /run/nginx нужна для развертывания PID nginx, он прописан в nginx.conf
RUN apk add --no-cache nginx \
    && addgroup -g 1000 -S nginxgroup \
    && adduser -u 1000 -S nginxuser -G nginxgroup \
    && mkdir -p /var/log/nginx /var/lib/nginx /run/nginx \
    && chown -R nginxuser:nginxgroup /etc/nginx/nginx.conf /var/log/nginx /var/lib/nginx /run/nginx

# Переключаемся на нашего непривилегированного юзера
USER nginxuser

# Просто документируем, что контейнер будет слушать на :8080 порту. Ни на что не влияет.
EXPOSE 8080

# Запускаем Nginx на переднем плане (foreground) с помощью флага -g и daemon off, чтобы контейнер не завершался сразу после старта.
# В целом CMD запускает главный процесс, пишем всегда в конце.
CMD ["nginx", "-g", "daemon off;"]
