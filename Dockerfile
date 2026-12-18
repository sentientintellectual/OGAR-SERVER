FROM node:22-alpine

WORKDIR /app

# Install build dependencies for native modules
RUN apk add --no-cache python3 make g++

COPY package*.json ./
RUN npm install --production

COPY . .

# Default port is 443 but can be overridden via settings.json
EXPOSE 443

CMD ["node", "cli/index.js"]
