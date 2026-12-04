cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.4"
  sha256 arm: "8e46318b992b82ee7c6139d688a47007c8906cd817222c70dd5d05e46540dc9a", intel: "55b3d1c3c6465db4a1a5d6d55d27a1c82e3815af0b41cc325f95f29a08e6d406"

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
