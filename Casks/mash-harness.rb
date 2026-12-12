cask "mash-harness" do
  version "0.1.9"
  sha256 "ba157e7559390569d166bf2d5726dce539d15c3fdfba2e87edb95b3c5a5b7408"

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
