cask "readtree" do
  version "0.10.1"
  sha256 "7009951e543274f5d2bd7312fba69929935928817e4460488c2721c3045bf13d"

  url "https://github.com/allisson/readtree/releases/download/v#{version}/readtree-#{version}-macos.zip"
  name "Readtree"
  desc "Read-only browser for code, documentation and Git changes"
  homepage "https://github.com/allisson/readtree"

  depends_on macos: :sequoia

  app "Readtree.app"
  binary "#{appdir}/Readtree.app/Contents/MacOS/readtree"

  zap trash: "~/Library/Application Support/readtree"

  caveats <<~EOS
    Readtree is not notarized by Apple, so macOS blocks it the first time.
    Open Readtree once, then go to System Settings > Privacy & Security and
    choose "Open Anyway". An update may ask for it again.
  EOS
end
