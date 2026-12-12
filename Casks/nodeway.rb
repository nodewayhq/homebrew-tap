cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.15"
  sha256 arm: "48265eda8de14f59a440b491514baa769a2932cb39fe668c2205668e795f77a0", intel: "b0fd6935e23d7b7f4eede1f8ecc7db17ea9668a17457622c809bb737c1d14cdf"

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
