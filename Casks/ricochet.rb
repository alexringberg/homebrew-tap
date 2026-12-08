cask "ricochet" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "30c1e6af233c1d09c568e3d659d522f2d1f4443641c82db7e3bc92c0ca41edc0",
         intel: "bd8c635497fd1fe01c7bab4dc8f9667f1d5667cc67432e839a4ecf8de1055183"

  url "https://github.com/alexringberg/homebrew-tap/releases/download/v#{version}/Ricochet_#{version}_#{arch}.dmg"
  name "Ricochet"
  desc "Fast, Git-native HTTP, GraphQL and gRPC API client for teams"
  homepage "https://github.com/alexringberg/Ricochet"

  depends_on macos: ">= :big_sur"

  app "Ricochet.app"

  zap trash: [
    "~/Library/Application Support/dev.ricochet.app",
    "~/Library/Caches/dev.ricochet.app",
    "~/Library/Preferences/dev.ricochet.app.plist",
    "~/Library/Saved Application State/dev.ricochet.app.savedState",
  ]
end
