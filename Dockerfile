# -----------------------------
# Stage 1 — Build da aplicação
# -----------------------------
FROM node:18-alpine AS build

WORKDIR /app

# Copia os arquivos de dependências primeiro (cache)
COPY package*.json ./

RUN npm install

# Copia o resto do projeto
COPY . .

# Cria build de produção
RUN npm run build


# -----------------------------
# Stage 2 — Servir com Nginx
# -----------------------------
FROM nginx:stable-alpine

# Remove html padrão do Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copia o build para a pasta padrão
COPY --from=build /app/build /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
