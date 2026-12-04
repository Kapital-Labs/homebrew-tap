cask "kitrove" do
  version "0.1.5"
  sha256 "bf51bfb6d2411e9d3fa685ae91b8b3b62373ca2167ce828c352cbfac3b799911"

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
