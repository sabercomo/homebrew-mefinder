cask "mefinder" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.9"
  sha256 arm:   "fd9456e7e061dd01a37c45eac44c9fa0a3e5d55909c22fede5079b9f3c3b80de",
         intel: "f53929ebd87a8c46aa2861e9d7c953ef013c3ab647ba26c95bf69977537c89e7"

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
