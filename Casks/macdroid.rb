cask "macdroid" do
  version "1.1.0"
  sha256 "383716950cb986a091b0359ade919b63975011e97e6ae1530c64199f55e2a9cd"

  url "https://github.com/wjchoi87/MacDroid/releases/download/v#{version}/MacDroid-#{version}-macos-arm64.zip"
  name "MacDroid"
  desc "Native DeX for macOS - mirror an Android phone, or use it as a desktop with app windows"
  homepage "https://github.com/wjchoi87/MacDroid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MacDroid.app"

  zap trash: "~/Library/Preferences/kr.macdroid.MacDroid.plist"
end
