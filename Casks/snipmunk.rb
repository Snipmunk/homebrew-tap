cask "snipmunk" do
  version "0.4.0"
  sha256 "f5348e722613d5a697df273f2f34412da92f6d2d65e9bdf6478de0cc35797be1"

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
