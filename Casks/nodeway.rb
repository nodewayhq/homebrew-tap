cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.45"
  sha256 arm: "0524baf438ad4a6a66e076228b98f5375771859fa40b9462eae62e29d435e2d1", intel: "095830c62a700e1b95007b16aa7fcc830c03eb386ee83a45c76081d8f9004f68"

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
