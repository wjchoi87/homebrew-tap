cask "kakaotolinear" do
  version "0.5.7"
  sha256 "6e9930bcdc134b9f2fe2078cbe21bd0bf7223c1000205b174998488ac11de582"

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
