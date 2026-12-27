cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.41"
  sha256 arm: "de486e93a7fb07433b8701c2960d394c2337d9a0539382b0a15953e840a45d71", intel: "c9e7fdcbac3c073ce33943af61afdf525b28d713e6db928802e07cfe52a74a6f"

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
