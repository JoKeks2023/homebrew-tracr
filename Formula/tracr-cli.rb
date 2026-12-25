class TracrCli < Formula
  desc "Local development diary and time ledger (command line)"
  homepage "https://tracr.jorisconrad.com/"
  version "0.13.0"
  url "https://github.com/JoKeks2023/tracr/releases/download/v#{version}/tracr-#{version}-universal-apple-darwin.tar.gz"
  sha256 "5fe3d605fd094c4999f3f0b6f92b60e6d91b82169bc4fff41f77f19700192116"
  license "AGPL-3.0-or-later"

  conflicts_with cask: "tracr"
  depends_on :macos

  def install
    bin.install "tracr"
  end

  test do
    assert_match "tracr", shell_output("#{bin}/tracr --version")
  end
end
