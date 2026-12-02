cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.1"
  sha256 arm: "64e8f1c572b97daad099e89f45c07b381571fa7f7cbd1837f2a6bd847f77d601", intel: "54703fde6ccaca1a5b2bbe6bcb9b972ee8d6331fdcd3d9fb2eb2eff87cc2661e"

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
