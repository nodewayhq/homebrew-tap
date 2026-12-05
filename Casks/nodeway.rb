cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.6"
  sha256 arm: "4b21e9005d12bd6ad26a952ebc14206ff4f603e84a9782098f411443210233c6", intel: "ede3ca03a841baefd835bc43f583dfdb7b3719ae6d976226cb689b4f6a6ba0c5"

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
