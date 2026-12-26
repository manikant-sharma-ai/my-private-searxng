# My Private SearXNG

A private, ad-free, tracker-free [SearXNG](https://github.com/searxng/searxng) metasearch engine with JSON API support for AI agents — hosted on [Render](https://render.com) (Free Tier, Docker).

This repository is ready to deploy as-is. Anyone can fork or use it to spin up their own private search endpoint in minutes.

## What This Is

- **Private metasearch**: Aggregates results from multiple search engines without tracking you or serving ads.
- **JSON API ready**: Built-in `/search?q=...&format=json` endpoint for AI agents, n8n workflows, OpenCode, MCP tools, and custom automations.
- **Lifetime-free hosting**: Runs on Render's free Docker web service on port `8080`.
- **Official entrypoint**: Uses the default entrypoint from `ghcr.io/searxng/searxng:latest` with no custom wrapper script (no startup crashes from `ENTRYPOINT`/`CMD` conflicts).
- **Production-minded defaults**: Rate limiting enabled, image proxy enabled, search telemetry disabled.
- **No deprecated images**: Built directly from the official `ghcr.io/searxng/searxng:latest` image (not `searxng/searxng-docker`).

## One-Click Deploy (Render Blueprint)

Deploy your own instance with one click:

[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/manikant-sharma-ai/my-private-searxng)

`render.yaml` configures a free Docker web service with `PORT=8080`, health check at `/`, and an auto-generated `SEARXNG_SECRET`.

## Manual Deploy on Render (Step-by-Step)

1. **Create a Render account** (if you don't have one): https://render.com
2. In the Render dashboard, click **New +** → **Web Service**.
3. Choose **Build and deploy from a Git repository** and connect this repo:  
   `https://github.com/manikant-sharma-ai/my-private-searxng`
4. Configure the service:
   - **Name:** `my-private-searxng` (or any name you like)
   - **Runtime:** `Docker`
   - **Plan:** `Free`
   - **Region:** choose the closest region to you
   - **Health Check Path:** `/`
5. Add environment variables:
   - `PORT` = `8080`
   - `SEARXNG_SECRET` = a long random string (**do NOT use `#` characters** in the secret)
6. Click **Create Web Service** and wait for the build to finish.
7. Open your app URL (e.g., `https://my-private-searxng.onrender.com`).

## JSON API Test

Once deployed, test the JSON endpoint with `curl` (replace `my-private-searxng` with your service name):

```bash
curl "https://my-private-searxng.onrender.com/search?q=python&format=json"
```

Example with common parameters:

```bash
curl "https://my-private-searxng.onrender.com/search?q=latest+ai+news&format=json&language=en&time_range=day"
```

### Quick notes for AI/automation use

- Use `format=json` for machine-readable results.
- The instance also serves the normal HTML UI at `/`.
- Respect rate limits if you automate requests.

## Keep-Alive Tip (Render Free Tier)

Render Free web services spin down after ~15 minutes of inactivity. To keep your instance warm:

- Use a free uptime monitor like [UptimeRobot](https://uptimerobot.com/)
- Create an **HTTP(s)** monitor pointing to your app URL (e.g., `https://my-private-searxng.onrender.com/`)
- Set the check interval to **5 minutes**

This reduces cold-start delays when your agents or tools call the API.

## Important Note About Upstream Engines

SearXNG is a metasearch engine that queries upstream sources (like Google, DuckDuckGo, Bing, etc.). On shared datacenter IPs (including Render), some upstream engines may occasionally rate-limit or temporarily block requests. When that happens:

- Other engines in the results may continue working normally
- Results can vary over time depending on upstream limits
- This is expected behavior for shared-hosted SearXNG instances, not a bug in this repo

## Repository Contents

- `Dockerfile` — Builds from `ghcr.io/searxng/searxng:latest`, copies custom config, sets `FORCE_OWNERSHIP=true`, exposes `8080`, and relies on the official entrypoint
- `settings.yml` — SearXNG settings (port `8080`, JSON enabled, limiter on, image proxy on, no telemetry)
- `limiter.toml` — Basic bot/rate-limit protection (includes Render internal network allowlist)
- `render.yaml` — Render Blueprint for one-click deploy

## Local Run (Optional)

If you want to test locally with Docker:

```bash
docker build -t my-private-searxng .
docker run --rm -p 8080:8080 -e SEARXNG_SECRET=change-me-locally my-private-searxng
```

Then open:

- UI: `http://localhost:8080`
- JSON: `http://localhost:8080/search?q=test&format=json`

## License / Notes

- This repository contains deployment configuration only.
- SearXNG itself is licensed and maintained by the upstream [SearXNG project](https://github.com/searxng/searxng).
- Review SearXNG docs for advanced tuning: https://docs.searxng.org/
