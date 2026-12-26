# MCP setup notes (placeholders only)

This directory records how I wire MCP servers into agent sessions. **No real
secrets, hosts, or account identifiers are stored here.** Every value below is a
placeholder resolved from the environment (`${VAR}`) at session start.

## Rules

- Keep real values in your shell profile, OS keychain, or a git-ignored `.env`.
  Never commit them; `.gitignore` already excludes `.env` and local override
  files.
- Configuration files that reference `${VAR}` are safe to commit; files with
  resolved values are not.
- An MCP server should get the narrowest credentials that still do the job
  (read-only where possible, scoped tokens, dedicated accounts).
- Logs and transcripts can contain tokens: do not paste server logs into
  issues or notes without redaction.
- On a shared or low-resource host, enable only the servers the current task
  needs; each server adds startup time, memory, and context surface.

## Environment variables (examples)

| Variable | Used for | Notes |
|---|---|---|
| `${GITHUB_TOKEN}` | GitHub MCP server | Fine-grained PAT, repo-scoped, short expiry |
| `${ISSUE_TRACKER_URL}` | Tracker MCP server | Base URL; no credentials in URL |
| `${ISSUE_TRACKER_TOKEN}` | Tracker MCP server | Read/write only if the task needs writes |
| `${OBSERVABILITY_URL}` | Metrics/logs MCP server | Read-only datasource token |
| `${OBSERVABILITY_TOKEN}` | Metrics/logs MCP server | Viewer role |
| `${DATABASE_URL}` | Database MCP server | Prefer a read-only replica or disposable DB |
| `${DOCS_TOKEN}` | Docs/wiki MCP server | Read-only scope unless editing docs |

## Example config shape (generic client)

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@example/github-mcp-server"],
      "env": { "GITHUB_TOKEN": "${GITHUB_TOKEN}" }
    },
    "observability": {
      "url": "${OBSERVABILITY_URL}",
      "headers": { "Authorization": "Bearer ${OBSERVABILITY_TOKEN}" }
    }
  }
}
```

Substitute the server package and key names from the server's own
documentation. The shape is illustrative, not a maintained manifest.

## Checklist before adding a server

1. Does an existing tool already cover this need?
2. What is the minimum credential scope, and can it be read-only?
3. Can the server be started with env placeholders only?
4. Is every committed value a `${VAR}` placeholder?
5. Have you verified `bash scripts/hygiene-scan.sh` stays clean?

## Catalog

`catalog.yaml` in this directory is a curated list of MCP servers worth
enabling, with a per-server access policy. Copy the schema for your own
servers; keep entries generic (upstream URL, license, capabilities,
policy) and keep connection values out.

Fields that matter most:

- `recommended_access` / `access_policy` — the intended constraint (for
  example restricted read-only mode, or a read-only API key).
- `agent_write_policy` — what the agent may do with the tool. The house
  pattern for data servers: `provide_sql_to_user_do_not_execute`. The agent
  writes the SQL or request in chat; the user runs anything that changes
  state. Server-side restrictions never replace database or cluster
  permissions: connect with a dedicated least-privilege credential.
- `capabilities` — what the server can do, in plain words, so a session can
  pick the narrowest tool that covers the need.

Before enabling a catalog server in a session, confirm its effective
permissions with the system owner, and record the image tag or digest you
run.

## Verification

```bash
# Show configured placeholder names without leaking values
grep -RIn '\${[A-Z_][A-Z0-9_]*}' mcp/ || true
# Confirm no resolved secrets slipped in
bash scripts/hygiene-scan.sh
```
