cask "teleport-connect@18" do
  version "18.11.18"
  sha256 "358c25d42ae7cf509026e14c7fb9822001961819438f3fcb94fa892f24438410"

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
