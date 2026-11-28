cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.2.77"
  sha256 arm: "2da41226fe362735b635a4514cc8e62f4f243332707eb7de2c82a5d69751db68", intel: "5051c56aa3c98d3eaf48cf159b49d8e50277426198c39efed000962d750b898b"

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
