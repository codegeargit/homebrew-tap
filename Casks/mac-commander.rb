cask "mac-commander" do
  version "1.18.0"
  sha256 "bac7cfdef0721212a997ba62327883ce635b52eb7dca7a45591cbe760aafc077"

  url "https://github.com/codegeargit/mac-commander-releases/releases/download/v#{version}/MacCommander-#{version}.dmg"
  name "Mac Commander"
  desc "Read Markdown in a project folder next to the terminal"
  homepage "https://maccommander.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MacCommander.app"
  binary "#{appdir}/MacCommander.app/Contents/Resources/mcom"

  zap trash: [
    "~/Library/Caches/ai.codegear.MacCommander",
    "~/Library/HTTPStorages/ai.codegear.MacCommander",
    "~/Library/Preferences/ai.codegear.MacCommander.plist",
  ]
end
