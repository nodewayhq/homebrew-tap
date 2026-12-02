cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.2"
  sha256 arm: "cc9ca3e2545f7e4f6883f2e19da4309745b44accb39830ecc0a3d887d1058361", intel: "2054816baabe1ff7e125fbf06874af81b0d9a77bd4acd5194801ba77ef3af147"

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
