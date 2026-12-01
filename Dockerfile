FROM nginx:1.31.10-alpine@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html favicon.ico icon.svg apple-touch-icon-180x180.png /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets
COPY privacidad /usr/share/nginx/html/privacidad
COPY terminos /usr/share/nginx/html/terminos
ARG GIT_SHA=dev
RUN printf '{"status":"ok","sha":"%s"}\n' "$GIT_SHA" > /usr/share/nginx/html/health
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD wget -qO /dev/null http://127.0.0.1/ || exit 1
