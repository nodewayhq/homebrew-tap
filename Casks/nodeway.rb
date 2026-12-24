cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.35"
  sha256 arm: "6a290f1e69d00447929dedbbbf4c227430c4b3e022aa88a3ff78be2e28162c53", intel: "5ee9c78e95f36be32581ba21cb8484da6c13e85836fc952ee60cd977871168a2"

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
