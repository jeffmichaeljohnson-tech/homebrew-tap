cask "compliahead-studio" do
  version "23.0.2"
  sha256 "d280134a7ad118223b46a6a51f6c2f7d7baaae270fae47d5f1464bde4e1d9489"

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
