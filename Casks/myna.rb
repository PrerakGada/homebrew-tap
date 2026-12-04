# frozen_string_literal: true

cask "myna" do
  version "0.7.0"
  sha256 "ee19f2cba07bd3d7b7f79e35fc6d82f01724f7602437eb1827ee9222b214707c"

  # No `verified:` — Homebrew 7 deprecates it and warns on every install; the
  # url already sits under the homepage, which is all the default check needs.
  url "https://github.com/PrerakGada/myna/releases/download/v#{version}/Myna-#{version}.dmg"
  name "Myna"
  desc "Always-on local TTS companion"
  homepage "https://github.com/PrerakGada/myna"

  # Defer to Sparkle for in-app updates instead of fighting it on every
  # `brew upgrade`. Users still get cask-driven upgrades when they explicitly
  # ask for them, but unattended `brew upgrade` won't replace the .app while
  # Sparkle is mid-download.
  auto_updates true
  depends_on formula: "myna-daemon"
  depends_on macos: :sonoma # the voice engine needs macOS 14; setup.sh refuses older

  app "Myna.app"

  zap trash: [
    "~/Library/Application Support/Myna",
    "~/Library/Caches/Myna",
    "~/Library/Logs/Myna",
    "~/Library/Preferences/dev.myna.app.plist",
    "~/Library/Saved Application State/dev.myna.app.savedState",
  ]
end
