cask "teleport-suite@19" do
  arch arm: "arm64", intel: "amd64"

  version "19.1.0"
  sha256 arm:   "c2b7bc49f5ec049f63a8ab7069e7ce5c04921616efc7bf10065e9d6ad3fef208",
         intel: "79ebeee851bb3284cc298fbab7620be7b33ea9ec4e46782bdb5e67992f66b3c8"

  url "https://cdn.teleport.dev/teleport-v#{version}-darwin-#{arch}-bin.tar.gz"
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
