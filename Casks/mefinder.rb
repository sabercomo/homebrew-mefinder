cask "mefinder" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.8"
  sha256 arm:   "81cb5577ac4d96850b38432e05cb6f8386037778a7b8c3aac2f8f6a9d75c6142",
         intel: "96d9411867777ccba4e7660a144a6fdc15a03044081d004a90f307a87bbecd54"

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
