cask "udspace" do
  version "0.0.56"
  sha256 "9780d3da55b02aa2fbb052d16cbff57f877e0b39e67375e6f7f89dc0c9ad0dc2"

  url "https://github.com/VasylHerman/UDSpace/releases/download/v#{version}/udspace-#{version}-macos-universal.tar.gz"
  name "UDSpace"
  desc "Keyboard-driven tiling window manager"
  homepage "https://vasylherman.github.io/UDSpace/"

  depends_on macos: :tahoe

  app "udspace-#{version}-macos-universal/UDSpace.app"
  binary "#{appdir}/UDSpace.app/Contents/MacOS/udspace"

  # Not notarized: clear the download mark so macOS does not block the first run.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/UDSpace.app"]
  end

  uninstall quit: "io.github.vasylherman.UDSpace"

  caveats <<~EOS
    Start UDSpace with:
      open -a UDSpace
    On the first start it asks for the Accessibility permission and waits until you grant it.
  EOS

  zap trash: "~/.config/udspace"
end
