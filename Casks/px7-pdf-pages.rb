cask "px7-pdf-pages" do
  version "1.0.4"
  sha256 "00a4077e6c061082ad4e08b1a21811c6af168cde0ade1eb992d3865d85abc7af"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-pdf-pages-#{version}/PX7PDFPages-#{version}.zip"
  name "PX7 PDF Pages"
  desc "Merge, split, extract, rotate, and reorder PDF pages"
  homepage "https://pdf.px7.digital/pages/"

  livecheck do
    url "https://pdf.px7.digital/pages/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 PDF Pages.app"

  zap trash: [
    "~/Library/Preferences/com.px7.pdf-pages.plist",
    "~/Library/Saved Application State/com.px7.pdf-pages.savedState",
  ]
end
