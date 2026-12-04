# Bun runs the worker's TypeScript directly (src/index.ts exports a `fetch` handler, which `bun` serves on $PORT).
FROM oven/bun:1-slim
WORKDIR /app
COPY src ./src
CMD ["bun", "--define", "__current_worker_version__=\"1.7.1-bun\"", "src/index.ts"]
