cask "rede" do
  version "2.8.0"
  sha256 "b2729c98642546f4212152b75dbfacc91ed86df1ebac1bf2c8995760e8e54db3"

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
