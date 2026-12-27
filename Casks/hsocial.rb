cask "hsocial" do
  version "0.7.6"
  sha256 "361e5b480d8399d80953a98b161cf77bf17ea98a7e48bf029faea8d7e496e09f"

  url "https://github.com/honestTai/hsocial/releases/download/v#{version}/hsocial_#{version}_macos_aarch64.dmg"
  name "hsocial"
  desc "Open-source local-first multi-device AI Agent workbench"
  homepage "https://github.com/honestTai/hsocial"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "hsocial.app"

  zap trash: [
    "~/Library/Application Support/studio.honesttai.hsocial",
    "~/Library/Caches/studio.honesttai.hsocial",
    "~/Library/Preferences/studio.honesttai.hsocial.plist",
    "~/Library/Saved Application State/studio.honesttai.hsocial.savedState",
  ]
end
