cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.11"
  sha256 arm: "e100cdedf740372be7a3d9e8915037aae4c7b6a69d77058b4f2c156abff4bce1", intel: "89a32878a04b072f48eed6efe408e3aa3e2d53da68c1f645a27c5b78a7b22ef4"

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
