cask "teleport-suite@18" do
  arch arm: "arm64", intel: "amd64"

  version "18.12.0"
  sha256 arm:   "de403745536da4967396fbed81a7e368ed221a608847dcd1e85f73d253c16aef",
         intel: "6400d1cc0e1d1c2765d5b61c73be89f170f0584df51bc9a5803e4a4e119bb0cd"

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
  depends_on macos: :ventura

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
