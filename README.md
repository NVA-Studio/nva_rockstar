# nva_rockstar

A free, lightweight Rockstar Editor recorder menu for FiveM by [NVA Studio](https://nva-studio.store), drawn with
**nva_lib** (required). Record clips in game and open the Rockstar Editor from a clean, keyboard-only menu.

<p align="left">
  <a href="https://nva-studio.store/"><img src="https://nva-studio.store/button-nva-studio-store.png" alt="NVA Studio Store" height="144"></a>
  &nbsp;
  <a href="https://discord.gg/RpmfNkMaTZ"><img src="https://nva-studio.store/button-nva-studio-discord.png" alt="NVA Studio Discord" height="144"></a>
</p>

## Features

- **Start Recording** a clip for the Rockstar Editor.
- **Start Action Replay** to keep a rolling replay buffer running.
- **Stop & Save** or **Stop & Discard** the current clip.
- **Open Rockstar Editor**, with an optional confirmation step, since opening it leaves the server. A recording in
  progress is saved first.
- The menu updates live when recording starts or stops.
- Every player can use it. No framework or database needed.

## Installation

1. Get **nva_lib** (free) from the [store](https://nva-studio.store/products/lib-ui-library).
2. Put `nva_rockstar` in your `resources` folder.
3. Add to `server.cfg`, after nva_lib:
   ```cfg
   ensure nva_lib
   ensure nva_rockstar
   ```
4. In game, type `/rockstar`.

## Config

`config.lua`:

```lua
Config.Command = 'rockstar'        -- opens the menu (/rockstar)
Config.MenuPosition = 'right'      -- 'right' or 'left'
Config.ConfirmBeforeEditor = true  -- ask before leaving the server for the Rockstar Editor
```

## License

**nva_rockstar is free, but it is not open source.** It's released under the
[NVA Studio Free Resource License](LICENSE). In short:

- ✅ Use it on servers you own or run, including servers that make money, and change it for your own server.
- ❌ Don't sell it, put it in anything paid, re-upload it anywhere else, or remove the credits.
- ❌ Don't claim it as your own or use the NVA Studio name or logo for your own products.

Want to share it? Link to this repository or to [nva-studio.store](https://nva-studio.store).
Questions or permission requests: [Discord](https://discord.gg/RpmfNkMaTZ).

`nva_lib` is a separate NVA Studio resource with its own license; this repository only uses its exports.

## Links

- **Store:** [nva-studio.store](https://nva-studio.store)
- **Docs:** [nva-studio.store/docs/rockstar](https://nva-studio.store/docs/rockstar)
- **Support:** [Discord](https://discord.gg/RpmfNkMaTZ)

© 2026 NVA Studio. All rights reserved except as granted in the [LICENSE](LICENSE).
