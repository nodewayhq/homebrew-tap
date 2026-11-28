cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.2.76"
  sha256 arm: "8b4d3cd3bd5d9b9f56bc4e2d6951b1e7bfebb5c186ba7a41cf952d369f74567a", intel: "07baa124a4ca663ffc4f996d8ef402b15ca0cfce513eb7916bb1ce83b1658173"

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
