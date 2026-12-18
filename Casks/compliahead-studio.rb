cask "compliahead-studio" do
  version "23.0.0"
  sha256 "11b8f647b9c711734fb2f2ea9e8c105968a2b49d40130b6280f9be79f4fca051"

  url "https://github.com/jeffmichaeljohnson-tech/compliahead/releases/download/v#{version}/CompliAhead_#{version}_universal.dmg"
  name "CompliAhead Studio"
  desc "AI compliance gap checker and publishing gate studio"
  homepage "https://compliahead.org"

  depends_on macos: ">= :sonoma"

  app "CompliAhead Studio.app"

  zap trash: [
    "~/Library/Application Support/org.compliahead.studio",
    "~/Library/Caches/org.compliahead.studio",
    "~/Library/Preferences/org.compliahead.studio.plist",
    "~/Library/Saved Application State/org.compliahead.studio.savedState",
    "~/Library/WebKit/org.compliahead.studio",
  ]
end
