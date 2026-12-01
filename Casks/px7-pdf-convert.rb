cask "px7-pdf-convert" do
  version "1.0.4"
  sha256 "b112be2c5cc3bc6a6591e40985e5e1fe79b946ade318b11c932ae24a24c99d7f"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-pdf-convert-#{version}/PX7PDFConvert-#{version}.zip"
  name "PX7 PDF Convert"
  desc "Convert PDFs, images, Markdown, and text locally"
  homepage "https://pdf.px7.digital/convert/"

  livecheck do
    url "https://pdf.px7.digital/convert/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 PDF Convert.app"

  zap trash: [
    "~/Library/Preferences/com.px7.pdf-convert.plist",
    "~/Library/Saved Application State/com.px7.pdf-convert.savedState",
  ]
end
