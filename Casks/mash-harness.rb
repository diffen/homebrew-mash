cask "mash-harness" do
  version "0.1.12"
  sha256 "0e41daae1223ad6e75540de8d75f36b7a7704a55d3c69873660af15b3fdd4a4f"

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
