cask "mash-harness" do
  version "0.1.25"
  sha256 "98f15d7c3b6b2d75aeddc14cfcb81cea42dc79b8ecfa5cd7a92344736aa201ad"

  url "https://github.com/diffen/homebrew-mash/releases/download/v#{version}/mash-#{version}-macos-arm64.dmg"
  name "mash"
  desc "Multi-agent harness that runs an implementer and a reviewer on one task"
  homepage "https://github.com/diffen/homebrew-mash"

  depends_on arch: :arm64
  depends_on formula: "python"

  app "mash.app"
  binary "#{appdir}/mash.app/Contents/Resources/mash.pyz", target: "mash"

  caveats <<~EOS
    On first launch, macOS can block mash because it cannot verify the developer.
    Open System Settings > Privacy & Security > Open Anyway to launch mash.

    Install and sign in to the provider CLIs that you want to use with mash.
    Put /opt/homebrew/bin before /usr/bin on your login shell PATH so python3 resolves to Homebrew Python 3.11 or later.
  EOS
end
