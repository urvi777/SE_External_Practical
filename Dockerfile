# Dockerfile for frontend (multi-stage)
FROM node:18-alpine AS build
WORKDIR /app
# copy package files first for caching
COPY package*.json ./
RUN npm ci
COPY . .
# build production bundle
RUN npm run build

# production image
FROM nginx:stable-alpine AS production
# remove default nginx index
RUN rm -rf /usr/share/nginx/html/*
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Copy custom nginx config if you need client-side routing
# COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]