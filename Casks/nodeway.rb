cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.28"
  sha256 arm: "6782d3135cee5df027e694b70a8edc3c61cecfacdb19626b8206e94cb5703fcb", intel: "eb8185bcadad6e4fdc79a09a828002fd39e3c49e6d69710d2f51cf103f24718d"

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
