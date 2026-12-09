cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.14"
  sha256 arm: "141b0e5db2a810c63359a2ac440128a196e02bdee51a7e5062c3c311e7e9c1c1", intel: "1e787b889950971a2f3734e60d7a93e21d336c5ef945787a01dd729454f648f6"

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
