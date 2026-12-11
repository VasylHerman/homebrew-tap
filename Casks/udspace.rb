cask "udspace" do
  version "1.0.26"
  sha256 "0ac24c2efc6e8ea4d8394d05d360755c3084fce58ae9ad9e1c0ec6fd5e9c839d"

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
