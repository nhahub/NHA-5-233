FROM node:24-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app

RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
RUN npm ci --omit=dev \
    && npm cache clean --force \
    && rm -rf /usr/local/lib/node_modules/npm /opt/yarn*

COPY src ./src
COPY migrations ./migrations
COPY scripts/migrate.js ./scripts/migrate.js

USER node
EXPOSE 3000
CMD ["node", "src/server.js"]