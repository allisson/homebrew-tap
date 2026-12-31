cask "readtree" do
  version "0.14.0"
  sha256 "164829081b1ec7e28f34fae81e89b3c3184aabe3b498fc1a8d96f5f7e4114dc6"

  url "https://github.com/allisson/readtree/releases/download/v#{version}/readtree-#{version}-macos.zip"
  name "Readtree"
  desc "Browser for code, documentation and Git changes"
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
