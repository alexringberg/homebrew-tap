cask "ricochet" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "7c683890d40cdd36fcbad35d32a44d374abf4dcb983e4e9bd17a212e6978e11f",
         intel: "b745cc348b6bd5dcc3f5b4aaf9ca9c229834b2179d7269c0cc092441770f312b"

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
