cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.23"
  sha256 arm: "89447dc6bfabd2032611e86ac3eee25b00571e5f09f2d56afb952b249d5bdd96", intel: "20f3be047e7273699dacfebb24eeb42ae1d367a5e2be27364a20dd78fcb45a1b"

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
