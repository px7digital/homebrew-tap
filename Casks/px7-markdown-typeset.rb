cask "px7-markdown-typeset" do
  version "1.3.15"
  sha256 "d27492fb4739a8b253d328fbea8888ee7885a2c00f87d55f59cbb66956728ce6"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-markdown-typeset-#{version}/PX7MarkdownTypeset-#{version}.zip"
  name "PX7 Markdown Typeset"
  desc "Export local Markdown as polished PDF, HTML, rich text, or LaTeX"
  homepage "https://markdown.px7.digital/typeset/"

  livecheck do
    url "https://markdown.px7.digital/typeset/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 Markdown Typeset.app"

  zap trash: [
    "~/Library/Preferences/com.px7.typeset.plist",
    "~/Library/Saved Application State/com.px7.typeset.savedState",
  ]
end
