# IzieStratt's Homebrew tap

```sh
brew tap iziestratt/tap
brew trust iziestratt/tap
```

Newer Homebrew asks you to trust a third-party tap once before it will load casks from it.

## Casks

| Cask | Install | Notes |
| --- | --- | --- |
| `vibetime` | `brew install --cask iziestratt/tap/vibetime` | My own app. |
| `camera-graph` | `brew install --cask iziestratt/tap/camera-graph` | Community cask, see below. |

## Formulae

| Formula | Install | Notes |
| --- | --- | --- |
| `fn-switch` | `brew install iziestratt/tap/fn-switch` | [Function key toggle](https://github.com/IzieStratt/fn-switch) for Minecraft and other apps. |

## Camera Graph (unofficial community cask)

[Camera Graph](https://cameragraph.app/) is made by Chase Farmer (RMX Media), not by me.
This cask is an unofficial, community-maintained way to install it with Homebrew,
made with the developer's OK. It installs the developer's own signed DMG from
[Remixee/cameragraph-releases](https://github.com/Remixee/cameragraph-releases)
and changes nothing in it.

- Needs macOS 15 or later on Apple silicon.
- This tap checks for new Mac releases every hour and bumps the cask automatically.
- The app also updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`.
- Problems with the cask: open an issue here. Problems with the app itself: contact the
  developer through [cameragraph.app](https://cameragraph.app/), not here.
