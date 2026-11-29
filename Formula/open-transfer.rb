class OpenTransfer < Formula
  desc "Share files between nearby devices over Wi-Fi, like AirDrop"
  homepage "https://itsonu.github.io/open-transfer/"
  version "4.1.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-macos-arm64-cli.tar.gz"
      sha256 "3785f65cb2d3ad554111c8977fc606d18631bf0ccab8736104ac38dd8d649048"
    end
    on_intel do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-macos-x64-cli.tar.gz"
      sha256 "a33135e23f4c7a17e6e674b1467527cccf8a7fd3f1f79c3eb9437f43e6bc8a36"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-linux-x64.tar.gz"
      sha256 "17abcc8ee68935922437ad5e18179ac02db5172ecd83e60080a10a8cc5a75318"
    end
  end

  def install
    bin.install "open-transfer"
  end

  service do
    run [opt_bin/"open-transfer", "--no-browser", "--no-qr"]
    keep_alive true
    log_path var/"log/open-transfer.log"
    error_log_path var/"log/open-transfer.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/open-transfer --version")
  end
end
