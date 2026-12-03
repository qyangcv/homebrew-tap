cask "rede" do
  version "2.7.4"
  sha256 "647f2b8e31d3b2ab3407a19a498d91d0aef98032930bb7371289048c6e17df25"

  url "https://github.com/qyangcv/Rede/releases/download/v#{version}/Rede-#{version}.dmg"
  name "Rede"
  desc "Native e-book reader for Chinese text"
  homepage "https://github.com/qyangcv/Rede"

  livecheck do
    url "https://github.com/qyangcv/Rede/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Rede.app"

  zap trash: [
    "~/Library/Application Support/Rede",
    "~/Library/Caches/dev.qyang.Rede",
    "~/Library/Caches/Rede",
    "~/Library/HTTPStorages/dev.qyang.Rede",
    "~/Library/HTTPStorages/dev.qyang.Rede.binarycookies",
    "~/Library/Preferences/dev.qyang.Rede.plist",
    "~/Library/WebKit/dev.qyang.Rede",
  ]
end
