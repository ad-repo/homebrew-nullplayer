cask "nullplayer" do
  arch intel: "-Intel"

  version "1.2.0"
  sha256 arm: "38e02c2d8d4f15c7d4441ef853f9a7c83317df3016c3f7f4b466bbfeff124c24", intel: "477de7f10e5fd653d023c9045e72ca17ec940945aa38a438f77334f40295eace"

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
