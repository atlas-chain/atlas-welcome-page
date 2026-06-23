# syntax=docker/dockerfile:1

FROM nginx:1.27-alpine

LABEL org.opencontainers.image.source="https://github.com/atlas-chain/atlas-welcome-page"
LABEL org.opencontainers.image.description="Atlas Chain welcome page (static site)"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
