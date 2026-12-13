cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.18"
  sha256 arm: "34dce5eadb61c5dcbf4090added6a3656da931ab48010febad90b7ae50baf6cf", intel: "c47d5421d8cff687a9994a2a6443440e1d0319b141c58ce8e77fec28375d5f86"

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
