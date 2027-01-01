cask "snipmunk" do
  version "1.1.3"
  sha256 "aa88c3869c69221dbf562eaa5da91014f4a933023f91e6ce832f22195784506f"

  url "https://snipmunk.app/desktop/#{version}/Snipmunk_#{version}_universal.dmg"
  name "Snipmunk"
  desc "Text expander: shortcuts and forms in every program"
  homepage "https://snipmunk.app/"

  livecheck do
    url "https://snipmunk.app/desktop/latest-download.json"
    strategy :json do |json|
      json["version"]
    end
  end

  app "Snipmunk.app"

  zap trash: [
    "~/Library/Application Support/app.snipmunk.desktop",
    "~/Library/Caches/app.snipmunk.desktop",
  ]
end
