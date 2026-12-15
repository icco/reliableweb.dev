FROM nginx:1.31-alpine

LABEL org.opencontainers.image.source=https://github.com/icco/reliableweb.dev
LABEL org.opencontainers.image.description="A marketing site for book"
LABEL org.opencontainers.image.licenses=MIT

COPY default.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/

ENV PORT=8080
EXPOSE $PORT
