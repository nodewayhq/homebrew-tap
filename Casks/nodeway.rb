cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.53"
  sha256 arm: "4df2794fad2053a4817c9cf1f9df19df3d9c207481a27c0a1ef17f5643407d89", intel: "0333df4ab0f0095aaed94f6a13239fc0861e2e91b5b91123702070e1d572960c"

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
