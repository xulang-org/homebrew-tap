# typed: false
# frozen_string_literal: true

class Fatext < Formula
  desc "Single-binary CLI client for fatext.com (E2EE messaging, MCP, P2P tunnels)"
  homepage "https://fatext.com"
  version "2.3.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/xulang-org/fatext-cli/releases/download/v2.3.2/fatext-v2.3.2-macos-arm64.tar.gz"
      sha256 "7a8fcaa039207d6356f42b41f7f751ce4984e800242f539a6c358bb713518ff"
    end

    on_intel do
      url "https://github.com/xulang-org/fatext-cli/releases/download/v2.3.2/fatext-v2.3.2-macos-x64.tar.gz"
      sha256 "65143c2f2e10a772381e200da4e42415beb0cd2f0751d4bfa30303c9b599455c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xulang-org/fatext-cli/releases/download/v2.3.2/fatext-v2.3.2-linux-arm64.tar.gz"
      sha256 "a53c692a6bc3ec9e6dfa0a2e84b98b8555dd9b05a6fde22766441d524ea3409b"
    end

    on_intel do
      url "https://github.com/xulang-org/fatext-cli/releases/download/v2.3.2/fatext-v2.3.2-linux-x64.tar.gz"
      sha256 "bc0128481588a9484317afe9b3485ba3fb9a9317faab98ea7ff52533f70c2304"
    end
  end

  def install
    bin.install "fatext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fatext --version")
  end
end
