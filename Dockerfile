# syntax=docker/dockerfile:1
FROM node:alpine3.22 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build
FROM httpd:alpine3.22
WORKDIR /usr/local/apache2/htdocs/
COPY --from=build /app/dist .
EXPOSE 80
