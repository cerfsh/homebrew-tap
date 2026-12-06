class Cerf < Formula
  desc "A shell."
  homepage "https://github.com/cerfsh/cerf"
  version "0.4.0"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.4.0/cerf-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "93e9f2d2a9e329f95d6298510a9f4847cb4a39515e9f5b36d05ca481a4b213a2"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.4.0/cerf-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "dcb169404573628d6e71fa4a5c63c141c65a6201cd66b92b63ad3d3c985fecf7"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/cerfsh/cerf/releases/download/v0.4.0/cerf-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "094dd5d83ed7128d843c1aa8531a13684d91c2b5441cf1deae4a960220b9def9"
    elsif Hardware::CPU.arm?
      url "https://github.com/cerfsh/cerf/releases/download/v0.4.0/cerf-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfac4c4f7fbd6da7557c09774d148ee22b13dfbca10a2b9da30d039e96f95ed5"
    end
  end

  def install
    bin.install "cerf"
  end
end
