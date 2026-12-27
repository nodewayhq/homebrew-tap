cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.39"
  sha256 arm: "b5ac206eda2be598840e3a674ae8e0ba5d59d06147768a0aac5b4fa5f5697bce", intel: "0cd17645cdac86aed20479aeeb77dd3128571a99215b1e219d204191c5d856d2"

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
