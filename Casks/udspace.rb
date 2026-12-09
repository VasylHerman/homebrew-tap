cask "udspace" do
  version "0.0.30"
  sha256 "45e0535fcda38dc08424b4f7fc37a67be267a6f4610d3108c0868a8ef6e06d00"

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
