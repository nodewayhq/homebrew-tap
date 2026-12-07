cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.10"
  sha256 arm: "c041a3e616bd9b115e82b54ecd288e0da05abb993170521ab8b59dfbc6cde06d", intel: "f7ebf0dc39ff03581b1605a715bd5f9214b84c8c36e80add11ae4e880005e9a0"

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
