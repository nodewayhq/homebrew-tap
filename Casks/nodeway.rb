cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.9"
  sha256 arm: "422a60a9cbbbba21ff4eea20151d29570d95aa6f8bb23813a6819f8cad802437", intel: "8f3f4b2034f0e6098a043700980dc70e03b0c003534973cc021a003a1acd5b15"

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
