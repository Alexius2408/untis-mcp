<div align="center">

<div align="center">
  <span style="font-size: 2.7em; font-weight: bold;">Untis MCP</span>
</div>
<br>
<a href="https://github.com/Alexius2408/untis-mcp/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Alexius2408/untis-mcp"></a>
<img alt="Android" src="https://img.shields.io/badge/Android-Termux-3DDC84?logo=android&logoColor=white">

---

### Ask Claude about your timetable.

<br/>

A Claude connector for WebUntis that runs on your Android phone.

<sub>Built with the help of [Claude Code](https://claude.com/claude-code).</sub>

</div>

---

## Why I built this

I wanted to ask Claude things like "when do I finish tomorrow?" or "what tests do I have next week?" without opening WebUntis every time. So I connected it.

## What Claude can do

- Today's and tomorrow's lessons, or any week
- Changes and cancelled lessons
- Exams and homework
- Messages and absences
- Timetables of other classes

Claude can only **read**. It can't change anything in WebUntis.

## Install

Open Termux and run:

```
curl -fsSL https://raw.githubusercontent.com/Alexius2408/untis-mcp/main/install.sh | bash
```

The part that talks to WebUntis is [webuntis-cli](https://github.com/heiko-schabert/webuntis-cli), a project by someone else. The installer asks which version of **that part** you want. Everything else (login page, Tailscale, settings app) is the same either way.

1. **Tested version** (recommended): the webuntis-cli version this repo was tested with. Fast to install and known to work, but it may miss newer changes of webuntis-cli.
2. **Newest webuntis-cli**: downloads the newest code of webuntis-cli and builds it on your phone. Takes a few minutes, and it might not work if webuntis-cli changed a lot since this repo was made. If it fails, you get the tested version instead.

Then it guides you through the rest. It also installs the [settings app](https://github.com/Alexius2408/mcp-settings) if you don't have it yet.

## Uninstall

Open Termux and run:

```
curl -fsSL https://raw.githubusercontent.com/Alexius2408/untis-mcp/main/uninstall.sh | bash
```

It removes Untis MCP step by step, the same way it was installed: services, programs, settings, logins and logs. At the end it shows you how to remove the connector in Claude and the machine in Tailscale.

## Your login

Untis MCP logs in like the Untis Mobile app. You need the **key** from your WebUntis profile (Profile → Sharing / Freigaben → Untis Mobile). Your password is not needed, and 2FA keeps working.

The key stays on your phone.

> **Adding it in Claude:** leave everything else (advanced settings, OAuth client ID/secret, headers) empty, just as it is. After the password, tap **Authorize**. If it doesn't connect, tap **Connect** again – a new address often needs a moment, so 5 to 10 tries are normal. If it still doesn't work after that, something is broken: check the connector's **Logs** tab in the settings app.

## How it works

1. **untis-mcp** runs in Termux and talks to your school's WebUntis.
2. **A login page** in front of it only lets Claude in with your password.
3. **Tailscale Funnel** gives it an https address so Claude can reach it.

## Disclaimer

Untis MCP is an independent project and is **not affiliated with or endorsed by Untis GmbH or Anthropic**. Untis and WebUntis are trademarks of Untis GmbH.

The Untis code is [webuntis-cli](https://github.com/heiko-schabert/webuntis-cli) by toughIQ (MIT), with one small change: the server only answers requests with the right token ([patches/token.patch](patches/token.patch)). The original README is in [UPSTREAM_README.md](UPSTREAM_README.md).

## License

The webuntis-cli code: [MIT](LICENSE-webuntis-cli).
Everything added here: [CC BY-NC-SA 4.0](LICENSE) © 2026 Alexius2408 – free to use, change and share, but no money and share your changes under the same license.
