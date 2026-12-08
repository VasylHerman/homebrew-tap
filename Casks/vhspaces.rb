cask "vhspaces" do
  version "0.27.12"
  sha256 "f756a54fea685f0bd5ea3f9f6970bce1da035f5e7dd09573cbddd1b6038ba268"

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
