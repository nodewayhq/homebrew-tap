cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.12"
  sha256 arm: "edc4e38b1e95b1d91a3a5f23b5b32eb136906714f5160fb1cbdea174098c2382", intel: "30651cba9f87c774f259718a3ddbe62377c0732d77937149b42d4b43cb6cee9a"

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
