cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.20"
  sha256 arm: "db001fe33b548363cd05d65aed15dff173dbebdc1a5a6d82f05135afb70dfbc7", intel: "b7f36d3f2eb43c99f07920c711fd6a0e9334539ab97932f3c85198531934bf36"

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
