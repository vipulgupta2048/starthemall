require("dotenv").config();
const { Octokit } = require("@octokit/rest");
const { createReadStream } = require("fs");
const { createInterface } = require("readline");

const TOKEN = process.env.GITHUB_TOKEN;

if (!TOKEN) {
  console.error(
    "Error: GITHUB_TOKEN is not set.\n" +
      "Create a .env file with GITHUB_TOKEN=ghp_your_token or export it as an environment variable."
  );
  process.exit(1);
}

async function starThemAll() {
  const octokit = new Octokit({ auth: TOKEN });

  const repoLines = createInterface({
    input: createReadStream("output.txt"),
    crlfDelay: Infinity,
  });

  let starred = 0;
  let skipped = 0;
  let failed = 0;

  console.log("⭐ Starring them all ...\n");

  for await (const line of repoLines) {
    const trimmed = line.trim();
    if (!trimmed) continue;

    // Extract owner/repo from a GitHub URL (e.g. https://github.com/owner/repo)
    const match = trimmed.match(
      /^https?:\/\/github\.com\/([^/]+)\/([^/.]+)/
    );

    if (!match) {
      console.warn(`⚠  Skipping invalid line: ${trimmed}`);
      skipped++;
      continue;
    }

    const owner = match[1];
    const repo = match[2];

    try {
      await octokit.request("PUT /user/starred/{owner}/{repo}", {
        owner,
        repo,
      });
      starred++;
    } catch (e) {
      if (e.status === 404) {
        console.warn(`⚠  Not found (404): ${owner}/${repo}`);
      } else if (e.status === 403) {
        console.error(
          `❌ Rate limit or forbidden (403): ${owner}/${repo} — ${e.message}`
        );
      } else {
        console.error(
          `❌ Error starring ${owner}/${repo}: ${e.status} ${e.message}`
        );
      }
      failed++;
    }
  }

  console.log(
    `\n✅ Done! Starred: ${starred} | Skipped: ${skipped} | Failed: ${failed}`
  );
}

starThemAll();