cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.37"
  sha256 arm: "1c682a6af2dca8e42a6821dac53975d5819721e6e2e691deae8aecf58ece32cc", intel: "819f1c94009cefca4fac13cbddb78fa31dbd7b1eabff7bdb23710702cfd44b63"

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
