FROM nginx:1.31.11-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html favicon.ico icon.svg apple-touch-icon-180x180.png /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY privacidad /usr/share/nginx/html/privacidad
COPY terminos /usr/share/nginx/html/terminos
COPY partials /usr/share/nginx/html/partials
ARG GIT_SHA=dev
RUN printf '{"status":"ok","sha":"%s"}\n' "$GIT_SHA" > /usr/share/nginx/html/health
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD wget -qO /dev/null http://127.0.0.1/ || exit 1
