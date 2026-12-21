# typed: false
# frozen_string_literal: true

class Fatext < Formula
  desc "Single-binary CLI client for fatext.com (E2EE messaging, MCP, P2P tunnels)"
  homepage "https://fatext.com"
  version "1.4.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.4.1-macos-arm64.tar.gz"
      sha256 "4edca684d464891cf6f22a0715d5fc8eec7f523b01a2b06c9caa597dfa7e21d5"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.4.1-macos-x64.tar.gz"
      sha256 "9eb4f53e7fcfd6e1a5cfef61d34d164fac483514bcda978c2e1894ac44b50c24"
    end
  end

  on_linux do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.4.1-linux-arm64.tar.gz"
      sha256 "620d09c21fc86fd740bde2cff1bfad17ea7447f64e5a829db7e4d8dc71f13cfa"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.4.1-linux-x64.tar.gz"
      sha256 "6570890e71504739505422d42a61fe7caa07620708b8ffe916f567f3c57b0259"
    end
  end

  def install
    bin.install "fatext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatext --version")
  end
end
