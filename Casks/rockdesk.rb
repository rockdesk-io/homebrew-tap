cask "rockdesk" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.31"
  sha256 arm:   "c69e17e86f746ca0c93c2fbe7b8b0795150bf6f0ce8f330a587e86452a253494",
         intel: "a15fd097b2a1b098cae6765bf0122bae6a8ebe3ed5bf3c6b059a3d12479db8c9"

  url "https://rockdesk.io/download/rockdesk-#{version}-macos-#{arch}.dmg?b=3a7e84a"
  name "RockDesk"
  desc "P2P remote desktop, 1-RTT FUSE mount, CLI and native MCP server via 9-digit ID"
  homepage "https://rockdesk.io/"

  livecheck do
    url "https://rockdesk.io/rockd-latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  app "rockd.app"
  binary "#{appdir}/rockd.app/Contents/MacOS/rds"

  zap trash: [
    "~/.config/rockd",
    "~/Library/Application Support/rockd",
    "~/Library/Preferences/io.rockdesk.rockd.plist",
  ]

  caveats <<~EOS
    RockDesk installs both the GUI app (`rockd.app`) and the `rds` CLI on your PATH.

    Quick start:
      1. Open RockDesk once to start the background daemon and get your 9-digit ID.
      2. Check status:
           rds status
      3. Mount a remote folder (1-RTT FUSE, no extra driver needed):
           rds <9-DIGIT-ID> mount :/srv/app ./app
      4. Wire into Claude Code via built-in MCP:
           claude mcp add rockd -- rds mcp
  EOS
end

