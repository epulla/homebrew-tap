cask "snipzy" do
  version "0.7.1"
  sha256 "6ef93c710e6a0370d12e8c0e5fb3dcdda6d62f5dbaf90ea78125bc8c5fb2d746"

  url "https://github.com/epulla/snipzy/releases/download/v#{version}/Snipzy-#{version}.zip"
  name "Snipzy"
  desc "Menu bar snipping tool with annotation and OCR"
  homepage "https://github.com/epulla/snipzy"

  depends_on macos: :sonoma

  app "Snipzy.app"
  binary "#{appdir}/Snipzy.app/Contents/MacOS/Snipzy", target: "snipzy"

  zap trash: "~/Library/Preferences/com.epulla.snipzy.plist"
end
