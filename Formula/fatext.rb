# typed: false
# frozen_string_literal: true

class Fatext < Formula
  desc "Single-binary CLI client for fatext.com (E2EE messaging, MCP, P2P tunnels)"
  homepage "https://fatext.com"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.3.0-macos-arm64.tar.gz"
      sha256 "f9a1e97b615fbfdabc54e91728f6354683a6ccf5a757d0774bd740d490014e5a"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.3.0-macos-x64.tar.gz"
      sha256 "54bf36dbc226cc4886a4c4e3102533a928eee4eaaeb577cd778384735bb4ac20"
    end
  end

  on_linux do
    on_arm do
      url "https://fatext.com/dl/fatext-v1.3.0-linux-arm64.tar.gz"
      sha256 "9b0674363dfec4674ce905f2797d7bab905cfb2ff6ce848c3e9835c252f5cf6f"
    end

    on_intel do
      url "https://fatext.com/dl/fatext-v1.3.0-linux-x64.tar.gz"
      sha256 "bc22083ed4adfd851649043b545a125d7b105349ceaa43f1f0f3283e5ebbf7d4"
    end
  end

  def install
    bin.install "fatext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatext --version")
  end
end
