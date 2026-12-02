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

The installer asks which version you want:

1. **Tested version** (recommended): fast and known to work, but maybe not the newest.
2. **Newest code from the original project**: built on your phone, takes a few minutes and might not work if the original changed a lot. If it fails, you keep version 1.

Then it guides you through the rest. It also installs the [settings app](https://github.com/Alexius2408/mcp-settings) if you don't have it yet.

## Your login

Untis MCP logs in like the Untis Mobile app. You need the **key** from your WebUntis profile (Profile → Sharing / Freigaben → Untis Mobile). Your password is not needed, and 2FA keeps working.

The key stays on your phone.

## How it works

1. **untis-mcp** runs in Termux and talks to your school's WebUntis.
2. **A login page** in front of it only lets Claude in with your password.
3. **Tailscale Funnel** gives it an https address so Claude can reach it.

## Screenshots

Coming soon.

## Disclaimer

Untis MCP is an independent project and is **not affiliated with or endorsed by Untis GmbH or Anthropic**. Untis and WebUntis are trademarks of Untis GmbH.

The Untis code is [webuntis-cli](https://github.com/heiko-schabert/webuntis-cli) by toughIQ (MIT), with one small change: the server only answers requests with the right token ([patches/token.patch](patches/token.patch)). The original README is in [UPSTREAM_README.md](UPSTREAM_README.md).

## License

The webuntis-cli code: [MIT](LICENSE-webuntis-cli).
Everything added here: [CC BY-NC-SA 4.0](LICENSE) © 2026 Alexius2408 – free to use, change and share, but no money and share your changes under the same license.
