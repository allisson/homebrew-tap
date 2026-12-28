cask "readtree" do
  version "0.10.0"
  sha256 "1c306882e835303a82caa637e730615489491ed311df85de01c0df259e4be5a3"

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
