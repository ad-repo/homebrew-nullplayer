cask "nullplayer" do
  arch intel: "-Intel"

  version "1.1.1"
  sha256 arm: "169ff4e64c9e74a3588b94a5406ef001843c0d0f8368e59561feeec85116d30d", intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/ad-repo/nullplayer/releases/download/#{version}/NullPlayer-#{version}#{arch}.dmg"
  name "NullPlayer"
  desc "Free open source media player with first-class headless CLI"
  homepage "https://github.com/ad-repo/nullplayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "NullPlayer.app"

  zap trash: [
    "~/Library/Application Support/NullPlayer",
    "~/Library/Caches/com.nullplayer.app",
    "~/Library/Preferences/com.nullplayer.app.plist",
    "~/Library/Saved Application State/com.nullplayer.app.savedState",
  ]

  # NOTE: Plex/Subsonic/Jellyfin/Emby tokens are stored in the macOS Keychain
  # under service "com.nullplayer.app" (see KeychainHelper.swift in the main
  # repo). `zap trash:` cannot remove keychain items. Users can remove them
  # manually with:
  #   security delete-generic-password -s com.nullplayer.app
end
