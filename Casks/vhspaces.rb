cask "vhspaces" do
  version "0.20.2"
  sha256 "3fdf49e6427848fa8db9037c44756f90426026e6eac3243785a297a669cb345f"

  url "https://github.com/VasylHerman/VHSpaces/releases/download/v#{version}/VHSpaces-#{version}.zip"
  name "VHSpaces"
  desc "Tiling window manager in the style of i3"
  homepage "https://vasylherman.github.io/VHSpaces/"

  depends_on macos: :sequoia

  app "VHSpaces.app"
  binary "#{appdir}/VHSpaces.app/Contents/Resources/bin/vhspaces"

  uninstall quit: "com.vasylherman.vhspaces"

  zap trash: "~/.config/vhspaces"

  caveats <<~EOS
    VHSpaces is not notarized by Apple yet. If macOS says it cannot verify the app, open
    System Settings → Privacy & Security and click "Open Anyway", or run:
      xattr -dr com.apple.quarantine /Applications/VHSpaces.app

    VHSpaces needs the Accessibility permission:
    System Settings → Privacy & Security → Accessibility → VHSpaces.

    Docs: https://vasylherman.github.io/VHSpaces/
  EOS
end
