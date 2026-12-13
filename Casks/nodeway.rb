cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.17"
  sha256 arm: "bf80fea390706ca9f55774a56ff41cfae1d47790cd1ea970de00d9aaa6c9408e", intel: "4c9f832f6bc0d38229277c762eb63f9e0343ffff74a2008af9d14fb592b283a4"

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
