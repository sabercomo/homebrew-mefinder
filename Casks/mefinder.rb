cask "mefinder" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.7"
  sha256 arm:   "b9a0226065eae648e73812e7d77c3dcd23b984dea3f93d37d30f7d65d8e2f18d",
         intel: "860c7eceb97c41f4da4adc7df5c5ccc1a2f9eb5344167acab58287b7ddd88082"

  url "https://github.com/sabercomo/MEFinder/releases/download/v#{version}/MEFinder-v#{version}-macos-#{arch}.dmg"
  name "MEFinder"
  desc "Local-first literature passage locator for PDF, DOCX and EPUB"
  homepage "https://github.com/sabercomo/MEFinder"

  livecheck do
    url "https://github.com/sabercomo/MEFinder/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MEFinder.app"
end
