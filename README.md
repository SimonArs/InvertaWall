# InvertaWall

A simple iOS tweak that swaps light and dark stock wallpapers
Dark mode shows the light wallpaper, light mode shows the dark one

## Features

- Swaps the light and dark variants of stock wallpapers
- On/off switch in Settings
- English and Russian interface

## Compatibility
| iOS | Package |
|---|---|
| 13 – 14 | rootful |
| 15 – 16 | rootless |

### Tested on
| iOS | Package | Jailbreak |
|---|---|---|
| iPhone SE (13.4.1) | rootful | Amethyst |
| iPhone 13 mini (15.3.1) | rootless | Dopamine |

> iOS 16 changed how wallpapers work, so the tweak may not fully work there.
> If something doesn't work or you see an error, please [create an issue](../../issues)

## Installation

1. Download `.deb` for your jailbreak from [Releases](../../releases).
2. Install it with Sileo, Zebra or Filza
3. Respring
4. Open **Settings - InvertaWall** and turn it on

## Building

You need [Theos](https://theos.dev) and iOS 15.6 SDK

```bash
git clone https://github.com/SimonArs/InvertaWall.git
cd InvertaWall
./b.sh
```

The packages appear in `packages/`.

## License
[MIT](LICENSE)
