# Claude Code Plugin Deployment Guide

A personal reference for vetting, choosing, and deploying Claude Code plugins/skills — built from a real deployment session covering a Humanizer skill, a marketing skill set, an MCP builder, and two LinkedIn skills.

## Why this exists

Claude Code's plugin ecosystem is mostly community-run marketplaces on GitHub. Before installing anything, it's worth checking:

- **Is it actively maintained?** (recent commits/releases, changelog with real version history)
- **Is it popular / vetted?** (star count, whether it's referenced by other curated marketplaces)
- **Official vs. community?** Anthropic's own `claude-plugins-official` marketplace should be checked first — it often already has what you're looking for under a name you wouldn't expect (see Gotchas below).

## What got deployed

| Requested | Source chosen | Why | Install method |
|---|---|---|---|
| Humanizer | `blader/humanizer` | Most established option found (~27k+ stars), active release history (v2.8.x), plain-Markdown skill so it's portable across agent harnesses | `/plugin marketplace add blader/humanizer` → `/plugin install humanizer@humanizer` |
| Marketing skill | `coreyhaines31/marketingskills` | Built by a known independent marketer, tightly scoped (CRO, copywriting, SEO, analytics, growth) rather than a huge unfocused bundle | `/plugin marketplace add coreyhaines31/marketingskills` → `/plugin install marketing-skills` |
| MCP Builder | `mcp-server-dev@claude-plugins-official` | Already present in the official marketplace under a non-obvious name — just needed enabling, no new marketplace required | `claude plugin enable mcp-server-dev@claude-plugins-official` |
| Skill Creator | `skill-creator@claude-plugins-official` | Already installed from the official marketplace | Already enabled — no action needed |
| Superpowers | `superpowers@claude-plugins-official` | Already installed from the official marketplace | Already enabled — no action needed |
| LinkedIn (posting/auto-publish) | `sergebulaev/linkedin-skills` | Pending | `/plugin marketplace add sergebulaev/linkedin-skills`, then confirm registered plugin id via `claude plugin list` before installing |
| LinkedIn (brand strategy) | `assafkip/linkedin-brand` | Pending | Manual copy — see Gotchas below, no `marketplace.json` in this repo |
| Firecrawl | `mendableai/firecrawl-mcp-server` | Pending — needs a Firecrawl API key first | `claude mcp add firecrawl --env FIRECRAWL_API_KEY=<key> -- npx -y firecrawl-mcp` |

See `PENDING.md` for the items not yet deployed.

## Gotchas learned this session

1. **Official marketplace plugins can hide under non-obvious names.**
   Looking for an "MCP builder"? The official `claude-plugins-official` marketplace has it as `mcp-server-dev`. Always run `claude plugin list` and scan the *whole* list before assuming you need a new marketplace.

2. **Repo name ≠ installable plugin id.**
   `claude plugin marketplace add <owner>/<repo>` registers the marketplace, but the actual installable plugin name can differ from the repo name. Always run `claude plugin list` right after adding a marketplace to find the real id before running `claude plugin install`.

3. **Not every skill repo is a proper marketplace.**
   Some skills (e.g. brand/strategy-style skills) ship without a `.claude-plugin/marketplace.json`. These can't be installed via `/plugin marketplace add` — they need a manual `git clone` + copy into `~/.claude/plugins/` instead.

4. **Status-check before you install anything.**
   Running a full status check first avoids duplicate marketplace adds and catches plugins that are already installed but disabled (cheaper to enable than reinstall).

## Standing health-check recipe

```bash
claude plugin list
claude plugin marketplace list
claude mcp list
claude --version
```

Bundled as a script in `status-check.sh` — run it before starting any new plugin deployment to see what's already there.

## Security note

Never commit `.env` files, API keys, or MCP server configs containing secrets to this or any repo. See `.gitignore`.
