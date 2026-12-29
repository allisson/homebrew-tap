cask "readtree" do
  version "0.11.0"
  sha256 "be06a87dcbb4ebfd759f6d330875bff8ba45fcbbd42fe42d6f3eeda985042c5a"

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
