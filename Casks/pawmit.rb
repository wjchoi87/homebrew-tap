cask "pawmit" do
  version "0.2.7"
  sha256 "2be0e63a4d6c86a2a95f0c4b961f1cc1dc711c947ca4e5dd644189b10eb6bd87"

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
