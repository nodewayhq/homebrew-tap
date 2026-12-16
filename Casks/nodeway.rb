cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.22"
  sha256 arm: "dfc49ab3b0ad0ddca9342f405cc4eafb04d47f71d1b2d0aa3d30aa11c629b472", intel: "dd622bf1932c1fe2b7cc04587d59d2c53327ce6c356df7094bf87f4ee6956842"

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
