cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.25"
  sha256 arm: "e265a7322920f9ff8c9f52738a5218961e215cbc2e38a2ec6abb9d5ec6d7d3e6", intel: "2c17d2804f22d297a88d57d9fed8fdab1d2f812619c695de395b2443f33671fb"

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
