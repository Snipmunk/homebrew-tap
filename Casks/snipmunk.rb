cask "snipmunk" do
  version "1.1.4"
  sha256 "5def8ac80662c954b636a02c7cdc2f8e254ccc0182f2c4380c0490f7939f9838"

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
