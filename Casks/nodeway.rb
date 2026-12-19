cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.27"
  sha256 arm: "8b8f4c439f8b6f7953a4fda685f0e606bcfefab8bad2e64378a04317cb97d1b0", intel: "5635e1a7cb2058c67dcf5e79a26c88ea04a4c6a97cd6bc07d93bdea48a70dd23"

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
