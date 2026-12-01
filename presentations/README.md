# Harp presentation

The source is [harp.md](harp.md). Its Marp theme is [theme/bonsai.css](theme/bonsai.css). The theme uses a developer-presentation layout inspired by the [.NET presentation template](https://github.com/dotnet/brand/tree/main/presentation-template), in Harp blue `#029fe3`: blue hero slides, light content slides, and dark code panels. Red appears only in the existing Bonsai logo. The theme also features the [official Harp logo](https://github.com/harp-tech/protocol/blob/main/assets/HarpLogo.svg), copied to [harp-logo.svg](harp-logo.svg). The site's partner logos are in `../assets/images/` if a credits slide is appropriate.

Preview in a Marp-enabled Markdown editor, or export from the repository root with:

```powershell
npx --yes @marp-team/marp-cli presentations/harp.md --theme presentations/theme/bonsai.css --allow-local-files --html -o presentations/harp.html
```

The deck is an editorial scaffold. Replace italic demo notes and confirm technical details before presenting. The [planning discussion](https://github.com/bonsai-rx/conference-planning/discussions/22) gives a 09:00–10:45 session slot; the draft content and Q&A blocks total about 85 minutes, leaving about 20 minutes for transitions, demos, and discussion.

Code examples follow the current [Toolkit](https://github.com/harp-tech/toolkit), [protocol schema](https://github.com/harp-tech/protocol/blob/main/schema/core.yml), [Behavior device schema](https://github.com/harp-tech/device.behavior/blob/main/device.yml), and [Harp Python quickstart](https://github.com/harp-tech/python#quickstart). [examples/heartbeat.bonsai](examples/heartbeat.bonsai) is copied from the Harp documentation's [filter-register workflow](https://github.com/harp-tech/harp-tech.github.io/blob/main/workflows/filter-register.bonsai). It filters the older `TimestampSeconds` register, so adapt that filter to `Heartbeat` for the proposed v2 live demo.
