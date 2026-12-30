cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.47"
  sha256 arm: "a54dec9a227226422f10df692ffe815dc1bfa9e845910dfd752c14a80496518e", intel: "e74c42f9a8920a5546d852c8a39cc1a2411abc003ae77a16a43d3cbf275e57b1"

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
