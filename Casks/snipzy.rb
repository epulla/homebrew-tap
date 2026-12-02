cask "snipzy" do
  version "0.7.0"
  sha256 "606e237b2ecd9c7bfb6e307b1ebff0e86d118f906955fe0d3ca64259a3949ad5"

  url "https://github.com/epulla/snipzy/releases/download/v#{version}/Snipzy-#{version}.zip"
  name "Snipzy"
  desc "Menu bar snipping tool with annotation and OCR"
  homepage "https://github.com/epulla/snipzy"

  depends_on macos: :sonoma

  app "Snipzy.app"
  binary "#{appdir}/Snipzy.app/Contents/MacOS/Snipzy", target: "snipzy"

  zap trash: "~/Library/Preferences/com.epulla.snipzy.plist"
end
