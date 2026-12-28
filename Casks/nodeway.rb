cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.42"
  sha256 arm: "62bd74f79d30e63da363a7653b053886368dd34f0d015e37c7f6015bd9957a6c", intel: "dfd8b5b774174ed3464033a0991e68ffe9b767cd32cf52fb76e1ed865d450f55"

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
