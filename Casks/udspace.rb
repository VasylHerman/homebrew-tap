cask "udspace" do
  version "0.0.17"
  sha256 "bb67292b1100668163c5aba89ce6c8b7597357a2b71f622d3763a328bc9ecdfe"

  url "https://github.com/VasylHerman/UDSpace/releases/download/v#{version}/udspace-#{version}-macos-universal.tar.gz"
  name "UDSpace"
  desc "Keyboard-driven tiling window manager"
  homepage "https://vasylherman.github.io/UDSpace/"

  binary "udspace-#{version}-macos-universal/udspace"

  # Not notarized yet: clear the download mark so macOS does not block the first run.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: "~/.config/udspace"
end
