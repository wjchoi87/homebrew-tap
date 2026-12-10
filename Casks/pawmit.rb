cask "pawmit" do
  version "0.2.6"
  sha256 "8a4f0d2bc35bd3b5afd532cfb0895e7608adb6b5f0adfe9ddd64ab21223ef804"

  url "https://github.com/wjchoi87/Pawmit/releases/download/v#{version}/Pawmit-#{version}.zip"
  name "Pawmit"
  desc "Desktop pet that answers AI coding agents' approval prompts"
  homepage "https://github.com/wjchoi87/Pawmit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pawmit.app"

  zap trash: "~/.pawmit"
end
