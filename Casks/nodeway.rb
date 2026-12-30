cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.48"
  sha256 arm: "ad5e44edd5a2feeac144ee2892ba2b9cf658f5190fb42617ae41ea98c3b7cd3f", intel: "6ce6847acafd5f9399d8f1ae470ceea935486c46b8c54b194135e7b6b41d70ac"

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
