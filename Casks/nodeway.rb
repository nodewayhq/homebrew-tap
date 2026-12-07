cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.8"
  sha256 arm: "2d81608930daa66c1b18092d30a7aefd08e2f65f5c5773e3290396c4de806cc4", intel: "c647046913bb589a3945e68a7e81e0bf6e8b1ed5bbfe69fbc7f4259a16fb0f8f"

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
