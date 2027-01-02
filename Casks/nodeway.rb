cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.54"
  sha256 arm: "fed3ac9db41189f8c7a75969bfc15de5e49f0d2204ed8913ebb9e93d80d7a85e", intel: "1ed53e1cce23434a35c706a7aae22053178214159140bf52d2db493b2a0eebf0"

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
