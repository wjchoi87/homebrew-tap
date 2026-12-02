cask "kakaotolinear" do
  version "0.5.2"
  sha256 "5d721f78484dc5109f80f589ac3624410745092f4a3aac3a0efcac3975fa3e85"

  url "https://github.com/wjchoi87/KakaoToLinear/releases/download/v#{version}/KakaoToLinear-#{version}.zip"
  name "KakaoToLinear"
  desc "Turn selected KakaoTalk messages into Linear issues with AI"
  homepage "https://github.com/wjchoi87/KakaoToLinear"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "KakaoToLinear.app"
  binary "#{appdir}/KakaoToLinear.app/Contents/MacOS/kakao-linear"

  zap trash: [
    "~/Library/Application Support/KakaoToLinear",
    "~/Library/Caches/com.kakaotolinear.app",
    "~/Library/HTTPStorages/com.kakaotolinear.app",
    "~/Library/Preferences/com.kakaotolinear.app.plist",
  ]
end
