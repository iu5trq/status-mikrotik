## MikroTik Telegram Internet Monitor

A MikroTik script that monitors internet status and sends updates to a Telegram bot, editing the same message every 5 minutes.

### Setup

1. Create a Telegram bot via [@BotFather](https://t.me/botfather) and get the token
2. Get your chat ID by opening in your browser:
```
   https://api.telegram.org/bot<YOUR_TOKEN>/getUpdates
```
   Send a message to your bot first, then look for `"id"` inside `"chat"`
   
3. Edit the script and replace `INSERT_TOKEN` and `INSERT_CHATID`
4. In MikroTik go to **System → Scripts**, create a new script and paste the code
5. In **System → Scheduler** create a new job with interval `00:05:00` and set **On Event** to the script name

### What it shows
- Internet status (OK / DOWN)
- Router uptime
- CPU usage
- Last updated time
