# typed: false
# frozen_string_literal: true

class Fatext < Formula
  desc "Single-binary CLI client for fatext.com (E2EE messaging, MCP, P2P tunnels)"
  homepage "https://fatext.com"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.3.1-macos-arm64.tar.gz"
      sha256 "d115b5de658b28fde79608936d11e5b58d8c6f716dd996a868934fa8ee7ae1d5"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.3.1-macos-x64.tar.gz"
      sha256 "b128da617f00e731f1a6bf1c4a8c7383076b14dd46a83a2a11d8030543a2ff4c"
    end
  end

  on_linux do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.3.1-linux-arm64.tar.gz"
      sha256 "aa2df1e187d646068535c35c990df354a6b6a86f61d6367d595eef5643864c9e"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.3.1-linux-x64.tar.gz"
      sha256 "9cb2631127997626186d1b99483c37da54eaf4c6b0e2b6ee5b18ad5b69a56727"
    end
  end

  def install
    bin.install "fatext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatext --version")
  end
end
