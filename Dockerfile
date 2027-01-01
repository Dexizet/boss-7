# Этап 1 (кухня): готовим файл index.html с помощью Python
FROM python:3.12-slim AS builder
WORKDIR /build
RUN python -c "open('index.html', 'w').write('<h1>Boss-7 OK!</h1>\n')"

# Этап 2 (подача): берём ТОЛЬКО готовый файл в лёгкий nginx
FROM nginx:1.27-alpine
COPY --from=builder /build/index.html /usr/share/nginx/html/index.html
