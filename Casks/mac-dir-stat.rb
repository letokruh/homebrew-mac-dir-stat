cask "mac-dir-stat" do
  version "0.7.0"
  sha256 "5e876dea80c3062afc51268dc6a3d03ee672ca4f2dec181ef8d953bc5d58e09f"

  url "https://github.com/Chartres/mac-dir-stat/releases/download/v#{version}/MacDirStat-#{version}.dmg"
  name "MacDirStat"
  desc "Treemap directory-size visualizer for macOS"
  homepage "https://github.com/Chartres/mac-dir-stat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "MacDirStat.app"
  binary "#{appdir}/MacDirStat.app/Contents/MacOS/mac-dir-stat"

  zap trash: [
    "~/Library/Application Support/mac-dir-stat",
    "~/Library/Application Support/MacDirStat",
    "~/Library/Preferences/sk.dravecky.mac-dir-stat.plist",
    "~/Library/Saved Application State/sk.dravecky.mac-dir-stat.savedState",
  ]
end
