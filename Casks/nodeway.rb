cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.51"
  sha256 arm: "7fcf86dae13b9781efb761f0933414fcb6e51b2c12cd1290d170a87bc90ad088", intel: "a05628aeaa0523d845d09802e3ab73ab16b4ef9c0d4caa61e937da765ac22751"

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
