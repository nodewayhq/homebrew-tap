cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.5"
  sha256 arm: "4b2c82483018ba13c9f5e1e055cfba78057ea65a7b496a92a91149ef8e1da3e1", intel: "30184b03c768111673f6efca37bc492f6cfa2c8be85ce8e3da8fbbf89c57bdc9"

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
