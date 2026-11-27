#!/usr/bin/env node
/**
 * Which CLIs need a release: npm's latest version of each tool in tools.json that this repo has no release for.
 *
 *   node scripts/check-npm.mjs          env: GITHUB_REPOSITORY, GH_TOKEN, ONLY=<tool|all>, FORCE=true|false
 *
 * Release tag per tool: <name>-v<version> (crossly-v0.2.0). FORCE=true rebuilds the current npm version even if its
 * release exists (the assets are replaced). Writes `builds=<json array>` and `any=true|false` to $GITHUB_OUTPUT.
 */
import { appendFileSync, readFileSync } from 'node:fs';

const { tools } = JSON.parse(readFileSync(new URL('../tools.json', import.meta.url), 'utf8'));
const repo = process.env.GITHUB_REPOSITORY || 'crossly-dev/homebrew-tap';
const only = process.env.ONLY && process.env.ONLY !== 'all' ? process.env.ONLY : null;
const force = process.env.FORCE === 'true';
const gh = { Accept: 'application/vnd.github+json', 'User-Agent': 'crossly-tap', ...(process.env.GH_TOKEN ? { Authorization: `Bearer ${process.env.GH_TOKEN}` } : {}) };

const builds = [];
for (const t of tools) {
  if (only && t.name !== only) continue;
  const res = await fetch(`https://registry.npmjs.org/${t.npm.replace('/', '%2F')}/latest`, { headers: { Accept: 'application/json' } });
  if (!res.ok) {
    console.log(`${t.name}: ${t.npm} not on npm (HTTP ${res.status}), skipped`);
    continue;
  }
  const { version } = await res.json();
  const tag = `${t.name}-v${version}`;
  const rel = await fetch(`https://api.github.com/repos/${repo}/releases/tags/${tag}`, { headers: gh });
  const exists = rel.ok;
  if (!exists && rel.status !== 404) throw new Error(`GitHub API ${rel.status} for ${tag}`);
  console.log(`${t.name}: npm ${t.npm}@${version}; release ${tag} ${exists ? 'exists' : 'missing'}${exists && force ? ' (forced rebuild)' : ''}`);
  if (!exists || force) builds.push({ ...t, version, tag, rebuild: exists });
}

console.log(builds.length ? `to build: ${builds.map((b) => b.tag).join(', ')}` : 'nothing to build');
if (process.env.GITHUB_OUTPUT) appendFileSync(process.env.GITHUB_OUTPUT, `builds=${JSON.stringify(builds)}\nany=${builds.length > 0}\n`);
