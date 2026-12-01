cask "px7-audio-edit" do
  version "1.1.5"
  sha256 "edf2772a99d6a6c67acb0ea0124525e55094f414a06911d9f0387df9cb955162"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-audio-edit-#{version}/PX7AudioEdit-#{version}.zip"
  name "PX7 Audio Edit"
  desc "Arrange, trim, fade, and mix audio on a multitrack timeline"
  homepage "https://audio.px7.digital/edit/"

  livecheck do
    url "https://audio.px7.digital/edit/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 Audio Edit.app"

  zap trash: [
    "~/Library/Preferences/com.px7.audio-edit.plist",
    "~/Library/Saved Application State/com.px7.audio-edit.savedState",
  ]
end
