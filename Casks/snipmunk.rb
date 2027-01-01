cask "snipmunk" do
  version "1.1.2"
  sha256 "cc9e37d9763fb15e51b340736aa8587d47847da7c9041d4839da5b3fb2dc60bd"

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
