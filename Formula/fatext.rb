# typed: false
# frozen_string_literal: true

class Fatext < Formula
  desc "Single-binary CLI client for fatext.com (E2EE messaging, MCP, P2P tunnels)"
  homepage "https://fatext.com"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.4.0-macos-arm64.tar.gz"
      sha256 "00bb634d71813cc3ae836b036d8e2248ca95a552456123561ff5025c358133a4"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.4.0-macos-x64.tar.gz"
      sha256 "d4e816b50cca5a511f178008fcbed31f12148411caab5622d2d837c5f05e588d"
    end
  end

  on_linux do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.4.0-linux-arm64.tar.gz"
      sha256 "95e6438ea5e96982c0ea7930ffe7a802179890d6a4051fec231d56abfe8dc386"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.4.0-linux-x64.tar.gz"
      sha256 "d9bdc353ef088c897894de3ae7f4e1f902e6fb52962ab3f0058041a3b0ab1ffa"
    end
  end

  def install
    bin.install "fatext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatext --version")
  end
end
