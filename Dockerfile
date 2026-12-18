<<<<<<< HEAD
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

# Default port is 443 but can be overridden via settings.json
EXPOSE 443

CMD ["node", "cli/index.js"]
=======
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

EXPOSE 8080

CMD ["node", "src/index.js"]
>>>>>>> f7b302d94cb959f00ce361c5d949b90682a84f02
