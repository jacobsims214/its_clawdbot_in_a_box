# Clawdbot Docker

AI agent with a **Web UI**. Chat with Claude through your browser, connect Signal/WhatsApp/Telegram later.

## Setup (3 steps)

```bash
# 1. Add your Anthropic API key
make setup

# 2. Start it
make start

# 3. Open the Web UI (includes auth token)
make open
```

Or manually:

```bash
echo "ANTHROPIC_API_KEY=sk-ant-xxx" > .env
echo "CLAWDBOT_GATEWAY_TOKEN=clawdbot-local-dev" >> .env
docker compose up -d
open "http://localhost:18789/?token=clawdbot-local-dev"
```

---

## Commands

```bash
make setup    # Configure API key + build
make start    # Start gateway
make open     # Open Web UI in browser
make stop     # Stop gateway
make logs     # View logs
make clean    # Remove everything
```

## Web UI Access

**URL with token:**
```
http://localhost:18789/?token=clawdbot-local-dev
```

Or paste `clawdbot-local-dev` into the Control UI settings.

## Docs

- https://docs.molt.bot/start/getting-started
- https://docs.molt.bot/web/dashboard
