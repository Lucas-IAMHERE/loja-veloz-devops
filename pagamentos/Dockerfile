# Estágio 1: Build (Puxa a imagem oficial do Node bem pequena)
FROM node:18-alpine AS builder
WORKDIR /app
COPY server.js .

# Estágio 2: Produção (Imagem final super leve e segura)
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app/server.js .

# Boa prática exigida no projeto: Rodar sem ser usuário root
USER node
EXPOSE 3000

# Comando para iniciar o serviço
CMD ["node", "server.js"]