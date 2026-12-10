# Unofficial community cask, made with the developer's OK.
# Camera Graph itself is made by Chase Farmer (RMX Media): https://cameragraph.app/
cask "camera-graph" do
  version "3.2.0"
  sha256 "52ae5ed6645b71a2e7215e043499afbb0abeb02ed0be0d2807b0998234c31dd0"

  url "https://github.com/Remixee/cameragraph-releases/releases/download/v#{version}/Camera-Graph.dmg",
      verified: "github.com/Remixee/cameragraph-releases/"
  name "Camera Graph"
  desc "Record, livestream and make virtual cameras from multiple video sources"
  homepage "https://cameragraph.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Camera Graph.app"

  zap trash: [
    "~/Library/Application Scripts/com.RMXMedia.CameraGraph",
    "~/Library/Containers/com.RMXMedia.CameraGraph",
    "~/Library/Group Containers/6XG9D44M79.com.RMXMedia.CameraGraph",
  ]
end
