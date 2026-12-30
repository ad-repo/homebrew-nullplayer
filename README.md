# homebrew-nullplayer

Personal [Homebrew](https://brew.sh) tap for [NullPlayer](https://github.com/ad-repo/nullplayer), a throwback open-source macOS music player.

## Install

```bash
brew install --cask ad-repo/nullplayer/nullplayer
```

That expands to `brew tap ad-repo/nullplayer && brew install --cask nullplayer`.

## Upgrade

```bash
brew update
brew upgrade --cask nullplayer
```

## Uninstall

```bash
brew uninstall --cask nullplayer
# Or, to also remove app data (Application Support, Preferences, Caches):
brew uninstall --cask --zap nullplayer
```

`--zap` does **not** remove Keychain entries for Plex/Subsonic/Jellyfin/Emby tokens. To clear those:

```bash
security delete-generic-password -s com.nullplayer.app
```

## Notes

- NullPlayer is signed and notarized by Apple.
- Homebrew picks the right build for your Mac, Apple silicon or Intel. The Intel build is experimental: please report problems.
- `depends_on macos: ">= :sonoma"` matches the app's `LSMinimumSystemVersion = 14.0`.

## Issues

Report cask-specific issues here. Report app bugs at [ad-repo/nullplayer/issues](https://github.com/ad-repo/nullplayer/issues).
