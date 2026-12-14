cask "pawmit" do
  version "0.2.8"
  sha256 "7d49c0936e0892d29b9795c96dd7431478b535380f6c87be50aca3aeda238423"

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
