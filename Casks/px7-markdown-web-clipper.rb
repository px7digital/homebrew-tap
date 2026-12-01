cask "px7-markdown-web-clipper" do
  version "1.0.12"
  sha256 "b6ddec1574bebfd64acd809554eb1094cd1dec3d31bf431f12afe5dec931289f"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-markdown-web-clipper-#{version}/PX7MarkdownWebClipper-#{version}.zip"
  name "PX7 Markdown Web Clipper"
  desc "Save Safari articles as local Markdown files with images"
  homepage "https://markdown.px7.digital/web-clipper/"

  livecheck do
    url "https://markdown.px7.digital/web-clipper/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 Markdown Web Clipper.app"

  zap trash: [
    "~/Library/Application Support/com.px7.webclipper",
    "~/Library/Preferences/com.px7.webclipper.plist",
  ]
end
