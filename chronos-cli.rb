class ChronosCli < Formula
  desc "Fast CLI tool for converting between ISO timestamps, epoch timestamps, and local time"
  homepage "https://github.com/bitshyam/chronos"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-macos-x86_64.tar.gz"
      sha256 "b333db112708b1daf7d30e8fe93047ec2c33afe1e7fc42a7e236fe63a1fdf516"
    else
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-macos-aarch64.tar.gz"
      sha256 "a3595773e5040e1651bfa430aad7ea72b8a6df879932a01b55100dd78c27dc37"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-linux-x86_64.tar.gz"
      sha256 "8822f9ddf36a457909a69313644bae20a6c8e5f73fe8beba4ab90a88fbd0b186"
    else
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-linux-aarch64.tar.gz"
      sha256 "78168f01c6f75f307fbc55f7331cee9b0dbd3de62766e05bac883d162f6b89a0"
    end
  end

  def install
    bin.install "chronos-cli" => "chronos"
  end

  test do
    system "#{bin}/chronos", "--help"
    output = shell_output("#{bin}/chronos 1702664832")
    assert_match "Epoch: 1702664832", output
    assert_match "ISO:", output
    assert_match "Local:", output
  end
end
