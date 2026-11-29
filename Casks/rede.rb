cask "rede" do
  version "2.7.2"
  sha256 "f39a340b78c5330d435a82764f375e2a45b5cc3791d3f1ec9a3e82ae3cfba02f"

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
