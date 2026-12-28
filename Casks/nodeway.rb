cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.43"
  sha256 arm: "3b0281e477e45f2e4919966831bb314ea93aa5df217ea4a275067f8bfd5a1a44", intel: "e283b212d0f388a1303bfc13452b1e6f2f18aaf891847b964cf148f52ab638da"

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
