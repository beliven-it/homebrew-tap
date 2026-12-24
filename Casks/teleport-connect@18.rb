cask "teleport-connect@18" do
  version "18.12.0"
  sha256 "6b3006ff607fb07c6d659a094a00a562affce0b72973c9faf25e8efc193cadbf"

  url "https://cdn.teleport.dev/Teleport%20Connect-#{version}.dmg"
  name "Teleport Connect 18"
  desc "Developer-friendly browser for cloud infrastructure (major 18)"
  homepage "https://goteleport.com/"

  # GitHub releases and tags miss most Teleport patches
  livecheck do
    url "https://goteleport.com/download/all-downloads/",
        user_agent: :browser
    regex(/["']v?(18(?:\.\d+)+)["']/i)
  end

  conflicts_with cask: [
    "teleport-connect",
    "teleport-connect@19",
  ]
  depends_on macos: :monterey

  app "Teleport Connect.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/gravitational.teleport.connect.sfl*",
    "~/Library/Application Support/Teleport Connect",
    "~/Library/Caches/Teleport Connect",
    "~/Library/Preferences/gravitational.teleport.connect.plist",
    "~/Library/Saved Application State/gravitational.teleport.connect.savedState",
  ]
end
