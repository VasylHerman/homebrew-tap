cask "udspace" do
  version "0.0.15"
  sha256 "e09eda55cb90d4ef3354aae2fbc52ec8ed1b3eb380bf673695f8e520662736d0"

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
