cask "teleport-suite@18" do
  arch arm: "arm64", intel: "amd64"

  version "18.11.18"
  sha256 arm:   "0e8ee186b8fa1028f0aa284db60aecdf67c57aa4f99c637ed2fd0af9ee029b2c",
         intel: "6836a0b41a3ab8735d2963473380e30b5445794b99f92309f87275bdcd5cd2d7"

  url "https://cdn.teleport.dev/teleport-v#{version}-darwin-#{arch}-bin.tar.gz"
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

  # Installed without root, unlike the upstream pkg, so that unattended installs work
  app "teleport/tsh.app"
  app "teleport/tctl.app"
  binary "#{appdir}/tsh.app/Contents/MacOS/tsh"
  binary "#{appdir}/tctl.app/Contents/MacOS/tctl"
  binary "teleport/tbot"
  binary "teleport/teleport"
  binary "teleport/fdpass-teleport"

  zap trash: "~/.tsh"
end
