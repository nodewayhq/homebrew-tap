cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.52"
  sha256 arm: "b22b0a42a2b684dc9110f69de7d1fe49411c9163bd661557efa151449d6438c0", intel: "a9efe58278009efbcb4eed1438a3f70ce01c41acbaa09b9976eb72a32343d051"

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
