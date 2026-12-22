cask "teleport-connect@19" do
  version "19.1.0"
  sha256 "1514d9fb751c2cbc5e86307d780d469d9b39f82d27f0c16f892b3d30cf594b7e"

  url "https://cdn.teleport.dev/Teleport%20Connect-#{version}.dmg"
  name "Teleport Connect 19"
  desc "Developer-friendly browser for cloud infrastructure (major 19)"
  homepage "https://goteleport.com/"

  # GitHub releases and tags miss most Teleport patches
  livecheck do
    url "https://goteleport.com/download/all-downloads/",
        user_agent: :browser
    regex(/["']v?(19(?:\.\d+)+)["']/i)
  end

  conflicts_with cask: [
    "teleport-connect",
    "teleport-connect@18",
  ]
  depends_on macos: :ventura

  app "Teleport Connect.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/gravitational.teleport.connect.sfl*",
    "~/Library/Application Support/Teleport Connect",
    "~/Library/Caches/Teleport Connect",
    "~/Library/Preferences/gravitational.teleport.connect.plist",
    "~/Library/Saved Application State/gravitational.teleport.connect.savedState",
  ]
end
