cask "vhspaces" do
  version "0.9.1"
  sha256 "7da7d0fdf90d1ec9de0084ae58716641d79857530aac0d52f056944f66d1abd1"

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
