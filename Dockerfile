FROM python:3.14-alpine

WORKDIR /app

RUN adduser -D --uid 10001 web

COPY index.html ./index.html

USER web

EXPOSE 8080

CMD ["python3","-m","http.server","8080", "--directory","/app","--bind","0.0.0.0"]
