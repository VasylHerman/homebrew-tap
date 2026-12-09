cask "vhspaces" do
  version "0.28.4"
  sha256 "0ae078ede0f76036fd5986e7406d75d4749c8f294674f5ca9b5171c2a2e1571f"

  url "https://github.com/VasylHerman/VHSpaces/releases/download/v#{version}/VHSpaces-#{version}.zip"
  name "VHSpaces"
  desc "Tiling window manager in the style of i3"
  homepage "https://vasylherman.github.io/VHSpaces/"

  depends_on macos: :sequoia

  app "VHSpaces.app"
  binary "#{appdir}/VHSpaces.app/Contents/Resources/bin/vhspaces"

  # Not notarized yet: clear the download mark, so macOS does not block the first launch. The
  # vhspaces command is inside the app, so this covers it too.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/VHSpaces.app"],
                   must_succeed: false
  end

  uninstall quit: "com.vasylherman.vhspaces"

  zap trash: "~/.config/vhspaces"

  caveats <<~EOS
    VHSpaces needs the Accessibility permission:
    System Settings → Privacy & Security → Accessibility → VHSpaces.

    Docs: https://vasylherman.github.io/VHSpaces/
  EOS
end
