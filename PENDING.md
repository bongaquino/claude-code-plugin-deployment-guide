# Pending Deployments

Items chosen and vetted but not yet installed as of the last status check.

## 1. LinkedIn — posting/auto-publish

- **Source:** `sergebulaev/linkedin-skills`
- **What it does:** writes human-sounding posts and comments, analyzes your feed, builds a publishing cadence; can auto-publish via a Publora integration (free tier, 15 posts/month)
- **Next steps:**
```bash
  claude plugin marketplace add sergebulaev/linkedin-skills
  claude plugin list   # confirm the actual registered plugin id before installing
  claude plugin install <confirmed-id>
```

## 2. LinkedIn — brand strategy

- **Source:** `assafkip/linkedin-brand`
- **What it does:** one-time setup of content pillars, About section, and posting cadence — a "personal brand OS" rather than an ongoing posting tool
- **Note:** this repo has no `.claude-plugin/marketplace.json`, so it can't be installed via `/plugin marketplace add`. Needs manual copy:
```bash
  git clone https://github.com/assafkip/linkedin-brand.git ~/Documents/Local_Repo/linkedin-brand
  mkdir -p ~/.claude/plugins
  cp -r ~/Documents/Local_Repo/linkedin-brand ~/.claude/plugins/linkedin-brand
```
  Then in Claude Code, just say "set this up" — it self-triggers.

## 3. Firecrawl MCP server

- **Source:** `mendableai/firecrawl-mcp-server` (official Firecrawl MCP server)
- **Blocker:** needs a free API key from firecrawl.dev (Settings → API Keys) before it can be added
- **Next steps once key is in hand:**
```bash
  claude mcp add firecrawl --env FIRECRAWL_API_KEY=<your_key> -- npx -y firecrawl-mcp
```
