FROM node:20-alpine AS build

WORKDIR /app

ARG VITE_REACT_APP_API_BASE_PROD_URL
ARG VITE_REACT_APP_WS_BASE_PROD_URL

ENV VITE_REACT_APP_API_BASE_PROD_URL=$VITE_REACT_APP_API_BASE_PROD_URL
ENV VITE_REACT_APP_WS_BASE_PROD_URL=$VITE_REACT_APP_WS_BASE_PROD_URL

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
