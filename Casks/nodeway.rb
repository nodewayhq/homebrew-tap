cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.29"
  sha256 arm: "2564641d99b85e2a29825ef7754db1a03c3aeb5e85d283e644848dddc925d426", intel: "07cd84b5ee18ee92c156033000e5a71e7a0f3944dd03464b66ab13c3d3744fe4"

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
