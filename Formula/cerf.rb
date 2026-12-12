class Cerf < Formula
  desc "A shell."
  homepage "https://github.com/cerfsh/cerf"
  version "0.5.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.5.0/cerf-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "591e17f13429768178e477e226618d7545eee38ffd0ba402ccedd555b77f82b4"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.5.0/cerf-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "cff8fd37ed455459551e4a52b898ee607cf0e8ae4824dbb91c80fd8477f6d914"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.5.0/cerf-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e602e204520d1c1f0abe2722733b7ddb0356f020d284e632c249f0533adf0cf6"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.5.0/cerf-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94cb011867090322a50046f9a92635fbc0cc86717b43a3ef7129117aa2880bb6"
    end
  end

  def install
    bin.install "cerf"
  end
end
