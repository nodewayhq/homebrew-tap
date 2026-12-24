cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.36"
  sha256 arm: "c47302934bd0d05e07ac8b62026b78c2822ab169b959550df0bcbfdf2e7215b0", intel: "ab3fb45db9f9356172bb0498f01e3a4dffc742df52b11126005081b5a9852de8"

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
