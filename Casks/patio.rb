cask "patio" do
  arch arm: "arm64", intel: "amd64"

  version "0.12.2"
  sha256 arm:   "2a946dbaf8cbedf7a8013642cd104dc70f23d709922b8b815717637bd1b17c9e",
         intel: "c54316dd2d63bc3c1d65652b15054cabdcd4abfe11fb0b4e3a9b48bd59716324"

  url "https://github.com/epulla/patio/releases/download/v#{version}/patio-darwin-#{arch}.zip"
  name "Patio"
  desc "Kanban boards with AI chats that can read and update your tickets"
  homepage "https://github.com/epulla/patio"

  depends_on :macos

  app "patio.app"

  zap trash: [
    "~/Library/Application Support/patio",
    "~/Library/Logs/patio",
    "~/Library/Preferences/io.github.epulla.patio.plist",
    "~/Library/WebKit/io.github.epulla.patio",
  ]
end
