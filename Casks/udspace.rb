cask "udspace" do
  version "0.0.11"
  sha256 "80c784f312551f1e35000f6dafc24c853f5e1bd7f9d79f06f4817fe20287756c"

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
