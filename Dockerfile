FROM alpine:3.20

RUN apk add --no-cache nginx \
    && addgroup -g 1000 -S nginxgroup \
    && adduser -u 1000 -S nginxuser -G nginxgroup \
    && mkdir -p /var/log/nginx /var/lib/nginx /run/nginx \
    && chown -R nginxuser:nginxgroup /etc/nginx/nginx.conf /var/log/nginx /var/lib/nginx /run/nginx

USER nginxuser
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
