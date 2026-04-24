# ==================== ЭТАП 1: СБОРКА ====================
FROM node:20-alpine AS build

WORKDIR /app

# Копируем файлы зависимостей
COPY package*.json ./

# Устанавливаем ВСЕ зависимости (включая react-scripts)
RUN npm install

# Копируем исходный код
COPY . .

# Собираем статику
RUN npm run build

# ==================== ЭТАП 2: ПРОДАКШН (NGINX) ====================
FROM nginx:stable-alpine AS production

# Копируем собранные файлы из первого этапа
COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]