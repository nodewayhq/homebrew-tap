cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.32"
  sha256 arm: "ddc960b7c063844eed02829121330390561213384f59a00fd457d34b52b874be", intel: "c63427a1fae5ba6f0ae67f094bc1f54f693c6aab1181db05eaf117a4cc432245"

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
