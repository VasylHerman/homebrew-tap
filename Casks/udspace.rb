cask "udspace" do
  version "1.0.16"
  sha256 "2893371eff7023ae7a6a819234571d4f50d8e66c2325f3ec6da73fedce913207"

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
