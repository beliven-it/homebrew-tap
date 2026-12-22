cask "teleport-suite@19" do
  version "19.1.0"
  sha256 "b92c23da0c6631271ab0e855595e38fa60809c5c582660cef5ed6f6e96b1736a"

  url "https://cdn.teleport.dev/teleport-#{version}.pkg"
  name "Teleport 19"
  desc "Modern SSH server for teams managing distributed infrastructure (major 19)"
  homepage "https://goteleport.com/"

  # GitHub releases and tags miss most Teleport patches
  livecheck do
    url "https://goteleport.com/download/all-downloads/",
        user_agent: :browser
    regex(/["']v?(19(?:\.\d+)+)["']/i)
  end

  conflicts_with cask: [
    "teleport-suite",
    "teleport-suite@17",
    "teleport-suite@18",
  ]
  depends_on :macos

  pkg "teleport-#{version}.pkg"

  uninstall pkgutil: [
              "(.*).com.gravitational.teleport.tctl",
              "(.*).com.gravitational.teleport.tsh",
              "com.gravitational.teleport",
            ],
            delete:  [
              "/usr/local/bin/fdpass-teleport",
              "/usr/local/bin/tbot",
              "/usr/local/bin/tctl",
              "/usr/local/bin/teleport",
              "/usr/local/bin/tsh",
            ]

  zap trash: "~/.tsh"
end
