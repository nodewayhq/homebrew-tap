cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.0"
  sha256 arm: "fae74c6e48f953f4c5c6fcfde26f233372d3a7c244571d0670108237fdbbd2ec", intel: "e5c452b993be8d8d44c9d19c045eb556a89974bc882f413bc307abee5c416158"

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
