cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.31"
  sha256 arm: "e23cff2af3bb703764228b22a7699ada7c541e705a0437e5cb7b367fd6e536eb", intel: "7d3f37c6c7908b2d0af1ff1aeb09f8ed0dcb3e52ad190b66d4a098be7d711ab0"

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
