cask "px7-pdf-convert" do
  version "1.0.5"
  sha256 "3436ba7c7f2b5430c0dcb9d7985db06d7270f09cb2c3bec31b76ff04a1a8adcc"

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
