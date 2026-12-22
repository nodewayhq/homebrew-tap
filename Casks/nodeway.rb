cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.30"
  sha256 arm: "45279706cd447ccfb8cd569b7e311c9a92bccfb80e37ba6e5114e121dd095f15", intel: "275d491bc7f70440ef3e2cfbd0f224161723b42745492b622c612097a9cbd376"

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
