cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.44"
  sha256 arm: "b3c74983e7ba67bc8c260e181d578342207f31ed87316ff783edba92d693693c", intel: "f5b5318c3fa4aadda5b24065b4ce85363b8917e10f16d6abadd8cded2d5e4c35"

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
