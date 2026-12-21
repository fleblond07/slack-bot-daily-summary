# 📚 Daily Learner

[![Slack](https://img.shields.io/badge/Slack-App-blueviolet?logo=slack&logoColor=white)]
[![Contributions welcome](https://img.shields.io/badge/contributions-welcome-brightgreen.svg)]

**Daily Learner** is a Slack app that helps you learn a little bit every day.
Pick a book, and every morning you’ll get a summary of a chapter (or a few pages) in a dedicated Slack channel.

Perfect for continuous learning without overwhelming your schedule.

---

## ✨ Features

- ⏰ **Daily summaries** of the book you choose.
- 💬 Works directly in Slack using slash commands.
- 🛠 Simple setup — self-host or extend as you like.

### Available Commands

- `/readme <book>` → Register the bot to summarize `<book>` every day.
- `/tips <technology>` -> Register the bot to give you a tip about a specific technology.
- `/list` → Show channels + registered summaries.
- `/reset` → Clear the schedule and start fresh.
- `/hello` → Quick test to check the bot is working.
- `/run` → For testing or just impatient users - This will run all scheduled jobs.


---

## 🚀 Self-Hosting

You can run **Daily Learner** yourself in just a few steps:

1. **Create a Slack app**
   - Go to [api.slack.com/apps](https://api.slack.com/apps).
   - Use the **app_manifest.json** provided in this repo.

2. **Set up secrets**
   - Store the app's secrets in Doppler, then give the container `DOPPLER_TOKEN`, `DOPPLER_PROJECT` and `DOPPLER_CONFIG`.

3. **Run the image**
   - Every push to `main` that passes the checks publishes `ghcr.io/fleblond07/slack-bot-daily-summary`, tagged `latest` and `sha-<commit>`.
   - Mount a volume on `/data`, writable by uid 10001: the SQLite databases live there (`DATA_DIR`).
   - For local Compose, keep the existing `./data` directory and make it writable by UID 10001 before running `docker compose up --build`. If the old container stored its databases in `/app`, stop it and copy both SQLite databases and any sidecars into `./data` before replacing it.

4. **Expose it with your domain**
   - Point your Slack app’s request URLs to the running app (your domain).

---

## 🤝 Contributing

Contributions are always welcome!

- Fork the repo.
- Create your branch.
- Open a Pull Request.

I’ll review it and merge if it makes sense 👍.

---

## 🔮 Upcoming Features

Here’s what’s next for Daily Learner:

- 🌍 Support for **multiple Slack workspaces**.
- 🧩 More flexibility in scheduling & content sources.

---

## 📜 License

MIT License — feel free to use, modify, and share.
