cask "udspace" do
  version "0.0.14"
  sha256 "6fc938aba61101eaa721a96f331f6f990605c93fef7e8cd176a03b105f4eff29"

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
