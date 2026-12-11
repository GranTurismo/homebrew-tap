cask "crossdrop" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.14.1"
  sha256 arm:   "1e45fc6d0261aed87ea93fd40dc2455cf6c8eb679e7baa1891f4dae5a1a99a78",
         intel: "c2f2d85bf05c4502d5bb7a96647fb8138a3bd60a9a87d39644050363ce831545"

  url "https://github.com/GranTurismo/crossdrop/releases/download/v#{version}/CrossDrop-#{version}-macos-#{arch}.dmg",
      verified: "github.com/GranTurismo/crossdrop/"
  name "CrossDrop"
  desc "Send files between phones and computers over your own Wi-Fi"
  homepage "https://crossdrop.gtgroup.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "CrossDrop.app"

  uninstall quit: "com.crossdrop.desktop"

  # Received files stay where they are (~/Downloads/CrossDrop): they belong to the person, not the app.
  zap trash: [
    "~/Library/Application Support/CrossDrop",
    "~/Library/Saved Application State/com.crossdrop.desktop.savedState",
  ]
end
