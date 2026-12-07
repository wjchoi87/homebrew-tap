cask "pawmit" do
  version "0.2.5"
  sha256 "4147d122ca6d63c5e35f49723f8f4ff80edb47b9d639ee502224b67f6ab6dfdb"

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
