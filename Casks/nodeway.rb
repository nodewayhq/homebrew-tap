cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.13"
  sha256 arm: "77a35a013b38f549911c5ba825206de5913af6e99fbeb5cd60ce24a851433bd3", intel: "79f79249f438bdfd0170bbc81736d314cead121162aea93ea153fa3d0862360f"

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
