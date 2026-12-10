cask "udspace" do
  version "1.0.2"
  sha256 "5532906458daf073f97ada085904bac9b24aaa7034a156746e2823b4f7cb0a3b"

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
