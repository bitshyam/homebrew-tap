class ChronosCli < Formula
  desc "Fast CLI tool for converting between ISO timestamps, epoch timestamps, and local time"
  homepage "https://github.com/bitshyam/chronos"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-macos-x86_64.tar.gz"
      sha256 "30712a553c43fffa9ee0b4e33c0dccf053a0f8009b08331618b9b4d0fd681215"
    else
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-macos-aarch64.tar.gz"
      sha256 "ebf456653343751cbd98ec3f2e4895bab331e0c820ebaa5af13cb1592183041c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-linux-x86_64.tar.gz"
      sha256 "56a5f2213c20dfd730cd1377a1398d340b05cd1ae9640da4a78ebc65c35ac8f8"
    else
      url "https://github.com/bitshyam/chronos/releases/download/v#{version}/chronos-linux-aarch64.tar.gz"
      sha256 "eb3b30eb5507c8b3f028a5fe4a5bca54b90d15883baefbb3b1af5be8203c456e"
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
