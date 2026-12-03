cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.3"
  sha256 arm: "2c2e5bb00a47adf66df2a163597d27a3350550da800f5242b04bacac7fe34076", intel: "1e5122ea6e336cfaafb14902e86a23b396f08e5ed914b97f65873e1b9bf49a8b"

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
