cask "kitrove" do
  version "0.1.7"
  sha256 "4f7b636307f74ed29ae33b92c7bb5d415060829e3b6c41ef000ea681adf175be"

  url "https://github.com/Kapital-Labs/kitrove/releases/download/v#{version}/kitrove-cli-aarch64-apple-darwin.tar.xz"
  name "Kitrove"
  desc "Portable agent environment management"
  homepage "https://github.com/Kapital-Labs/kitrove"

  livecheck do
    skip "Updates require reviewed provenance and native acceptance"
  end

  conflicts_with cask: ["kitrove-rc", "kitrove-rc@5.5"]
  depends_on arch: :arm64
  depends_on :macos

  binary "kitrove-cli-aarch64-apple-darwin/kitrove"

  caveats <<~EOS
    Start with: kitrove
    Setup and compatibility: https://kitrove.dev/docs/
  EOS
end
