cask "vhspaces" do
  version "0.12.1"
  sha256 "46b7ea361da8c7637c3832aff1dfd88f19cfd931d60ca8065864f5c6169e05bc"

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
