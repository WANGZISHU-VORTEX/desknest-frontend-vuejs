FROM node:24 AS builder

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
COPY .env.example .env
RUN npm run build

FROM nginx:1.29.0

COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]