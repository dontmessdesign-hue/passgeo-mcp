FROM node:20-alpine

WORKDIR /app

COPY package.json ./
COPY bin ./bin

RUN chmod +x ./bin/passgeo-mcp.mjs

ENTRYPOINT ["node", "/app/bin/passgeo-mcp.mjs"]
