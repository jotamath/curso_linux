version: '3.8'

services:
  database:
    image: mysql:8.0
    restart: always
    environment:
      MYSQL_ROOT_PASSWORD: ${DB_PASSWORD}
      MYSQL_DATABASE: meubanco
    volumes:
      - ./sql/init.sql:/docker-entrypoint-initdb.d/init.sql

  app:
    build: ./app
    restart: always
    depends_on:
      - database
    environment:
      DB_HOST: database
      DB_NAME: meubanco
      DB_USER: root
      DB_PASS: ${DB_PASSWORD}

  nginx:
    image: nginx:latest
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
    ports:
      - "4500:80"
    depends_on:
      - app