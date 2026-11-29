cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.2.78"
  sha256 arm: "b517fbd31b923fc407e539a029f5b8c3b1beddcb50e4f367aa1fa0fc5ee5e6c6", intel: "3bdd3a68053f950d136cae87502229eb010c924f26e722917bc8cb80d8aa61e9"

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
