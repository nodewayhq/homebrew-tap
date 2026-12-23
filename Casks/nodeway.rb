cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.34"
  sha256 arm: "540a410919328e63faf273d8e01010ad47da26f770a160d5a60dd932656dcbe2", intel: "a91baca6276059c37f9e48a7a6a76229f0e6af2b88862ad65af0f3271a55cdc1"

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
