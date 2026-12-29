cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.46"
  sha256 arm: "d766ddaeb0719a4fc244a54913215f9399b4c68bcb9946388f791fcfb08567fd", intel: "8c0be050bdd2702c766cd80d2e48969d8733d45b6fcf8d6ac31e730183c3e8fb"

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
