FROM oven/bun:1.4-alpine

WORKDIR /app/
COPY package.json bun.lock /app/
RUN bun install --frozen-lockfile --production
COPY . /app/
EXPOSE 8000

CMD ["bun", "proxy.js"]
