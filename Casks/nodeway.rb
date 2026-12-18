cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.26"
  sha256 arm: "219a8fbe9bc8a7dbca1437b8c128e22d17601782e8172e09de3b1046654fcef2", intel: "9f3499e54e36fad683d64fa288198eb4b1ce1e3b01089aa9f71bf3303e183dfe"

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
