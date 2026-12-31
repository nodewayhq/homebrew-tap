cask "nodeway" do
  arch arm: "mac", intel: "mac-x64"

  version "0.3.50"
  sha256 arm: "17df6af4847b1283d8f7c4f321408b88ba94017e7786fe2b1cca316394414a03", intel: "80e8c3805f4c46d1b6438839e3e045e2de1522bd493821cd65f460f37a50339d"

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
