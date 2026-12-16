cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.21"
  sha256 arm: "bf699a99605561aef9bbbdd54a9aca3566098dec813e5059f14a2936a6986aa2", intel: "95b07b94557b2ce77fead454eac3d377fc14b11d14ee17c164ab980899d07e87"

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
