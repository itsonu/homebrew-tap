class OpenTransfer < Formula
  desc "Share files between nearby devices over Wi-Fi, like AirDrop"
  homepage "https://itsonu.github.io/open-transfer/"
  version "4.1.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-macos-arm64-cli.tar.gz"
      sha256 "f11a97ba2d389972697f38af184c26432115d70b46f53cd1093723ea1de2656a"
    end
    on_intel do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-macos-x64-cli.tar.gz"
      sha256 "cd5d6367854e8db94ad93ebcf759a48d9b9240bebfafcac26d8dce4b44ac0089"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/itsonu/open-transfer/releases/download/v#{version}/open-transfer-linux-x64.tar.gz"
      sha256 "4f9a5c6824757dc7a812b1d27517bd180af6477a0a0743d7535c9196576c2440"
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
