FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

# Default port is 443 but can be overridden via settings.json
EXPOSE 443

CMD ["node", "cli/index.js"]
