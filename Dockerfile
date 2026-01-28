# Clawdbot - AI Agent with Web UI + Browser
# Includes Chromium for web browsing capabilities

FROM node:24-bookworm-slim

# Install system dependencies + Chromium
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    git \
    # Chromium and dependencies
    chromium \
    fonts-liberation \
    fonts-noto-color-emoji \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libcups2 \
    libdbus-1-3 \
    libdrm2 \
    libgbm1 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libx11-xcb1 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxkbcommon0 \
    libxrandr2 \
    xdg-utils \
    && rm -rf /var/lib/apt/lists/*

# Tell Playwright/Puppeteer to use system Chromium
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium
ENV PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/usr/bin/chromium

# Install clawdbot globally via npm
RUN npm install -g clawdbot@latest

# Create config directory
RUN mkdir -p /root/.clawdbot

EXPOSE 18789

# Run the gateway
CMD ["clawdbot", "gateway", "--port", "18789", "--bind", "lan", "--verbose", "--allow-unconfigured"]
