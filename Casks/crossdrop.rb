cask "crossdrop" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.14.2"
  sha256 arm:   "e92f6f7a6ea11ac27d6c63cbe4909cc70a41c7ad0c5fe1e96ca040ba439fe8a1",
         intel: "cdbdd98dd405a784028883367aee4d1cb823a452820b90896bbe1c38f98c3180"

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
