class Cerf < Formula
  desc "A shell."
  homepage "https://github.com/cerfsh/cerf"
  version "0.7.1"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.1/cerf-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "3e37e7de2fcbcee79de4324b7eebdac297324fc23e826e8939388be4d45097b7"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.1/cerf-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "4029c919fc36efb9dc11d044c9466d445a2b9d48702c20b06ee9f31d23ac00a7"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.1/cerf-0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dee72fc3d005966bb26f3758cd7d13ac321344ed16a482fbb6a13f76f92a5b49"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.7.1/cerf-0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79e31a4ecdb43259c5f1f6c32b122b5e408965a4d479bda4eab2bad0dbfb591d"
    end
  end

  def install
    bin.install "cerf"
  end
end
