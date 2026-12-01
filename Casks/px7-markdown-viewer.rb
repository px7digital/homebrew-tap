cask "px7-markdown-viewer" do
  version "1.3.13"
  sha256 "ec1457744dcbfab4f1c70f682c2b8d226f8c930f6d6201cb1bf71175f5234c47"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-markdown-viewer-#{version}/PX7MarkdownViewer-#{version}.zip"
  name "PX7 Markdown Viewer"
  desc "Preview, open, and edit Markdown files locally"
  homepage "https://markdown.px7.digital/markdown-viewer/"

  livecheck do
    url "https://markdown.px7.digital/markdown-viewer/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 Markdown Viewer.app"

  zap trash: [
    "~/Library/Preferences/com.px7.markdownviewer.plist",
    "~/Library/Saved Application State/com.px7.markdownviewer.savedState",
  ]
end
