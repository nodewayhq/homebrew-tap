cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.38"
  sha256 arm: "50f8204a45aeaa75c7a2babbd5f58a71c17bf1a698925acb41f028a02c21548f", intel: "b83222ad83919e0fd964be7dd2011a8213b1a642cf5e2c28ff0d3d79b6d293e1"

  url "https://nodeway.app/download/#{arch}?v=#{version}"
  name "Nodeway"
  desc "See how any codebase fits together"
  homepage "https://nodeway.app/"

  livecheck do
    url "https://nodeway.app/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Nodeway.app"

  zap trash: [
    "~/.codebase-atlas",
    "~/Library/Application Support/Nodeway",
    "~/Library/Preferences/com.codebaseatlas.app.plist",
    "~/Library/Saved Application State/com.codebaseatlas.app.savedState",
  ]
end
