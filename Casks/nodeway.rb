cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.33"
  sha256 arm: "e4fcaefd34d6e044cd0c3298bd752e798b638282139ebb0b3de4f5b74e6ac054", intel: "87d291188c0ba13553afff8abe12ed0123e6cc23b8c2e20e1b5be41dd6657887"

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
