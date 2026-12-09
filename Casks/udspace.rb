cask "udspace" do
  version "0.0.2"
  sha256 "f519b6be0fb06508fdd2ebc5dd398c172340729c77da62fab45f66f077d39074"

  url "https://github.com/vasylherman/udspace/releases/download/v#{version}/udspace-#{version}-macos-universal.tar.gz"
  name "UDSpace"
  desc "Keyboard-driven tiling window manager"
  homepage "https://vasylherman.github.io/udspace/"

  binary "udspace-#{version}-macos-universal/udspace"

  # Not notarized yet: clear the download mark so macOS does not block the first run.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: "~/.config/udspace"
end
