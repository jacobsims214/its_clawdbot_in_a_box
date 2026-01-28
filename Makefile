.PHONY: setup start stop logs status clean help open approve fix

# Default target
help:
	@echo ""
	@echo "🦞 Clawdbot Commands"
	@echo ""
	@echo "  make setup    - Configure API key and build container"
	@echo "  make start    - Start the gateway"
	@echo "  make open     - Open the Web UI in browser"
	@echo "  make stop     - Stop the gateway"
	@echo "  make logs     - View live logs"
	@echo "  make status   - Check if running"
	@echo "  make fix      - Clear session locks if agent is stuck"
	@echo "  make approve  - Show/approve pending device pairings"
	@echo "  make clean    - Remove container and volumes"
	@echo ""

# Interactive setup - asks for API key
setup:
	@echo ""
	@echo "🦞 Clawdbot Setup"
	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
	@echo ""
	@if [ -f .env ]; then \
		echo "⚠️  .env already exists. Overwrite? [y/N] "; \
		read confirm; \
		if [ "$$confirm" != "y" ] && [ "$$confirm" != "Y" ]; then \
			echo "Keeping existing .env"; \
			echo ""; \
		else \
			echo "Enter your Anthropic API key:"; \
			echo "(Get one at https://console.anthropic.com/)"; \
			echo ""; \
			read -p "API Key: " apikey; \
			echo "ANTHROPIC_API_KEY=$$apikey" > .env; \
			echo "CLAWDBOT_GATEWAY_TOKEN=clawdbot-local-dev" >> .env; \
			echo ""; \
			echo "✅ Saved to .env"; \
		fi \
	else \
		echo "Enter your Anthropic API key:"; \
		echo "(Get one at https://console.anthropic.com/)"; \
		echo ""; \
		read -p "API Key: " apikey; \
		echo "ANTHROPIC_API_KEY=$$apikey" > .env; \
		echo "CLAWDBOT_GATEWAY_TOKEN=clawdbot-local-dev" >> .env; \
		echo ""; \
		echo "✅ Saved to .env"; \
	fi
	@echo ""
	@echo "🔨 Building container..."
	@docker compose build
	@echo ""
	@echo "✅ Setup complete!"
	@echo ""
	@echo "Run 'make start' to launch, then 'make open' for the Web UI"
	@echo ""

# Start the gateway
start:
	@if [ ! -f .env ]; then \
		echo "❌ No .env file found. Run 'make setup' first."; \
		exit 1; \
	fi
	@echo "🚀 Starting Clawdbot..."
	@docker compose up -d
	@echo ""
	@echo "✅ Running!"
	@echo ""
	@echo "Open the Web UI:"
	@echo "  http://localhost:18789/?token=clawdbot-local-dev"
	@echo ""

# Open Web UI in browser
open:
	@open "http://localhost:18789/?token=clawdbot-local-dev"

# Stop the gateway
stop:
	@echo "⏹️  Stopping Clawdbot..."
	@docker compose down
	@echo "✅ Stopped"

# View logs
logs:
	@docker compose logs -f

# Check status
status:
	@docker compose ps

# Fix stuck agent (clear session locks)
fix:
	@echo "🔧 Clearing session locks..."
	@docker compose exec clawdbot sh -c "find /root/.clawdbot -name '*.lock' -delete"
	@echo "🔄 Restarting..."
	@docker compose restart
	@echo "✅ Fixed!"

# Approve pending device pairings
approve:
	@echo "📋 Pending devices:"
	@docker compose exec clawdbot clawdbot devices list
	@echo ""
	@echo "To approve, run: docker compose exec clawdbot clawdbot devices approve <request-id>"

# Clean up everything
clean:
	@echo "🧹 Cleaning up..."
	@docker compose down -v --rmi local --remove-orphans
	@rm -f .env
	@echo "✅ Cleaned"
