cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.24"
  sha256 arm: "7a31b685d5034175bcc258c69103f7ee6cd88dd90fd93fdc5e804725561bf08d", intel: "dcb10bbea43fdfbb5e01bf1972d1702b23859a2584907fcfd9217c11df172e7e"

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
