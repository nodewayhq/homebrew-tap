cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.49"
  sha256 arm: "7979a0456078567b4adee424f2b8fae994f6e3a1d006bb9361f579463e15fce5", intel: "ff2818317fe6ec32138598226859c11207af84c410d9d16ef2eb9ce449f15f69"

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
