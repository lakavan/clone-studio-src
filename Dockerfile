FROM mcr.microsoft.com/playwright:v1.49.1-jammy
ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://huggingface.co/datasets/lakavan/clone-studio-src /opt/clone-studio-src
WORKDIR /opt/clone-studio-src/frontend
RUN npm ci --include=dev && npm run build
WORKDIR /opt/clone-studio-src/backend
RUN npm ci --include=dev && npm run build
ENV NODE_ENV=production
WORKDIR /opt/clone-studio-src/backend
CMD ["node", "dist/index.js"]
