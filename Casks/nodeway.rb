cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.7"
  sha256 arm: "0064b6710c1bed77ecbdb66dff734aecdc0ffdb089722745c975185a37c3e5a0", intel: "deab341e2574b453efa44a17a67eb96a1cf4a4d3d0f3e219a20397dc0efc32ab"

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
