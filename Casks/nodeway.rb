cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.19"
  sha256 arm: "9fa1f43a39664719b929b10fc961fa00f709f74c78f6f8b1bc6827c0fb5ed0d7", intel: "e0e04e40b05eeeb45de018a6b4ae06687b47759cdbb94b790ae8e2fc1158aacb"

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
