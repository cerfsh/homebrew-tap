class Cerf < Formula
  desc "A shell."
  homepage "https://github.com/cerfsh/cerf"
  version "0.6.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.6.0/cerf-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9cd2ee65497e7e8cbc10a7866b15dab0ffbc819ea8b0e970a320bf03248be7be"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.6.0/cerf-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f320ac1bb3aa11ed006a0786c43a2b619d0ffc1941855d9c437a4c4b621a3487"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.6.0/cerf-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c34e4c1db699e103c1c0e2b53b4e451f46db50be5ddd453cf48429d16cee11ea"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.6.0/cerf-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cc49276575f223935b684064bb6cc8a95ff1be2feda81588ccf3400bc6f723c"
    end
  end

  def install
    bin.install "cerf"
  end
end
