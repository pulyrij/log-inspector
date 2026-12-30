FROM node:26 AS backend-build
WORKDIR /usr/local/app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

FROM node:26-slim AS final
WORKDIR /usr/local/app
COPY --from=backend-build /usr/local/app/node_modules ./node_modules
COPY package.json ./
COPY back/ ./src
COPY public/ ./src/static
EXPOSE 3000
CMD ["node", "src/server.js"]