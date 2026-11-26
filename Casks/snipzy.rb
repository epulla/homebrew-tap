cask "snipzy" do
  version "0.6.1"
  sha256 "e8464cd23cfa6fa70ebe180f9c277d6f7655bc81ecd2a395c406ad2a472da9da"

  url "https://github.com/epulla/snipzy/releases/download/v#{version}/Snipzy-#{version}.zip"
  name "Snipzy"
  desc "Menu bar snipping tool with annotation and OCR"
  homepage "https://github.com/epulla/snipzy"

  depends_on macos: :sonoma

  app "Snipzy.app"

  zap trash: "~/Library/Preferences/com.epulla.snipzy.plist"
end
