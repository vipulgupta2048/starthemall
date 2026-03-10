# ⭐ Star Them All

> Preserve your GitHub contribution graph by starring every repo you're associated with.

**Star Them All** is a lightweight script that stars every single repository your GitHub account is associated with — public and private alike.

---

## 🤔 Why?

You can lose years of contributions when you leave a company, because private contributions disappear once you leave an organization.

After reading about [isaacs/github#1138](https://github.com/isaacs/github/issues/1138), this tool was built to keep the GitHub commit graph intact when leaving an organization. It is a simple, brute‑force solution: star everything you were ever associated with.

> **Tip:** Also follow [GitHub's best practices for leaving a company](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-your-personal-account/best-practices-for-leaving-your-company) when you use the same personal/work GitHub account.

### 💡 Why star *all* repos and not just the ones you contributed to?

GitHub's API doesn't provide contribution data beyond 100 entries in a straightforward way — see this [Stack Overflow discussion](https://stackoverflow.com/questions/20714593/github-api-repositories-contributed-to) for details.

---

## 🛠️ How It Works

1. **`fetch-repos.sh`** — Uses the GitHub API to fetch every repository associated with your account and writes the list to `output.txt`.
2. **`index.js`** — Reads `output.txt` and stars each repository via the GitHub API using [Octokit](https://github.com/octokit/rest.js).

---

## 🚀 Getting Started

### Prerequisites

| Tool | Version |
|------|---------|
| [Node.js](https://nodejs.org/) | >= 18 |
| [npm](https://www.npmjs.com/) | >= 8 |
| [jq](https://jqlang.github.io/jq/) | any |
| [curl](https://curl.se/) | any |

You also need a **GitHub Personal Access Token** with the `repo` and `user` scopes.
[Create one here →](https://github.com/settings/tokens/new?scopes=repo,user)

### Setup

```bash
# 1. Clone the repo
git clone https://github.com/vipulgupta2048/starthemall.git
cd starthemall

# 2. Install dependencies
npm ci

# 3. Create a .env file with your GitHub token
echo "GITHUB_TOKEN=ghp_your_token_here" > .env

# 4. Fetch all your repos
npm run fetch        # or: bash fetch-repos.sh > output.txt

# 5. Star them all!
npm start            # or: node index.js
```

---

## 📂 Project Structure

```
starthemall/
├── index.js           # Stars repos listed in output.txt
├── fetch-repos.sh     # Fetches all associated repos from GitHub
├── package.json
├── .env               # Your GitHub token (not committed)
└── README.md
```

---

## 🤝 Contributing

This project was created in a pre‑vibe‑coding world. Contributions, issues, and feature requests are welcome! Feel free to open a PR.

## 📝 License

[MIT](https://opensource.org/licenses/MIT) © [vipulgupta2048](https://github.com/vipulgupta2048)
