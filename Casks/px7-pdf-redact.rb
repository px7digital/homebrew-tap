cask "px7-pdf-redact" do
  version "1.0.4"
  sha256 "5fa6b049964dbdd754ea723342071be8b27ae87d42cbac61b4332865c5a1b4ae"

  url "https://github.com/px7digital/homebrew-tap/releases/download/px7-pdf-redact-#{version}/PX7PDFRedact-#{version}.zip"
  name "PX7 PDF Redact"
  desc "Permanently redact text, images, or areas from PDF files"
  homepage "https://pdf.px7.digital/redact/"

  livecheck do
    url "https://pdf.px7.digital/redact/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :sonoma

  app "PX7 PDF Redact.app"

  zap trash: [
    "~/Library/Preferences/com.px7.pdf-redact.plist",
    "~/Library/Saved Application State/com.px7.pdf-redact.savedState",
  ]
end
