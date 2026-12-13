cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.16"
  sha256 arm: "1c02562e1cf7160ad15e58e675032e2853c72b451e8fcc518b989fd849f39dfc", intel: "8265914bc3418e40cc69d26ee237b0405af3bf566eab6040ea352b8657e4a51c"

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
