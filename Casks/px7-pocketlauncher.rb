cask "px7-pocketlauncher" do
  version "1.752"
  sha256 "c5bb6743f53211c76107d47d7a4e9808682f3c4a0350db4c2c99c35ca476d703"

  url "https://github.com/px7digital/homebrew-tap/releases/download/pocketlauncher-#{version}/PocketLauncher.zip"
  name "PocketLauncher"
  desc "Turn an iPhone into a local app and shortcut control deck"
  homepage "https://pocketlauncher.app/"

  livecheck do
    url "https://pocketlauncher.app/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "PocketLauncher.app"

  uninstall launchctl: "com.px7.pocketlauncher",
            quit:      "app.pocketlauncher.mac"

  zap trash: [
    "~/Library/Application Support/PocketLauncher",
    "~/Library/LaunchAgents/com.px7.pocketlauncher.plist",
    "~/Library/Preferences/app.pocketlauncher.mac.plist",
  ]
end
