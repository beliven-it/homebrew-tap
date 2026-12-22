cask "teleport-suite@18" do
  version "18.11.18"
  sha256 "a6146e6c676bf35aca007fb3620c23713e5ea04f1b1beee9cb99b4b8b3f7b150"

  url "https://cdn.teleport.dev/teleport-#{version}.pkg"
  name "Teleport 18"
  desc "Modern SSH server for teams managing distributed infrastructure (major 18)"
  homepage "https://goteleport.com/"

  # GitHub releases and tags miss most Teleport patches
  livecheck do
    url "https://goteleport.com/download/all-downloads/",
        user_agent: :browser
    regex(/["']v?(18(?:\.\d+)+)["']/i)
  end

  conflicts_with cask: [
    "teleport-suite",
    "teleport-suite@17",
    "teleport-suite@19",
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
