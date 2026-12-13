cask "rede" do
  version "2.8.1"
  sha256 "5680478b3dc98661099f938aa68628ab2223f790f54fc530b361c7f838fcda2e"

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
