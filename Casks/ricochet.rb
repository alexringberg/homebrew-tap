cask "ricochet" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "388b2d60ae12c6f587d92aa67a5f1b9da0dd411f99a489da99878937c76006e1",
         intel: "3a050fdabea5c9eab74e5d2fea83a08b55a6f1efd40d28486bdb6cd5aebfbabc"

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
