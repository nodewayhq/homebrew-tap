cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.40"
  sha256 arm: "d4455dae7d537c6da8f4c5c9e4c5446e7e11671b5f497831697bc822fd56a458", intel: "c5f59b9139a061ae05336c84c435c73b5334052e40c593fdf88c725726043900"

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
