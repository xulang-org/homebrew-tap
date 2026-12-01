# typed: false
# frozen_string_literal: true

class Xum < Formula
  desc "GPU-first multi-core media & AI engine written in Xu"
  homepage "https://github.com/xulang-org/xum"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.0/xum-v0.3.0-macos-arm64.tar.gz"
      sha256 "f45ac2e9c72140ee711f30feb2f603f7041e9ff61580f826efd341b71ae5390c"
    end

    on_intel do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.0/xum-v0.3.0-macos-x64.tar.gz"
      sha256 "07773ca775a0a24c9c69e5799907b8501d7b7ff67b54b8d00a393ef41e0d0d1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.0/xum-v0.3.0-linux-arm64.tar.gz"
      sha256 "715c7f550c8c6e310d7d6ab32ea29dc150ebeb4828331cfb24c93dd19ff0b4ca"
    end

    on_intel do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.0/xum-v0.3.0-linux-x64.tar.gz"
      sha256 "a1e0f6ee4579e6cae024c9350dee1fba395983f3630bf82b63a8225aba21ab8e"
    end
  end

  def install
    libexec.install "xum", "native"
    bin.write_exec_script libexec/"xum"
    doc.install "README.md", "CHANGELOG.md", "BENCHMARK_VS_FFMPEG.md"
    doc.install "docs/CLI.md" if File.exist?("docs/CLI.md")
  end

  test do
    assert_match "xum #{version}", shell_output("#{bin}/xum --version")
    portable = shell_output("#{bin}/xum platform --test-portable")
    assert_match "\"ok\":true", portable
    assert_match "\"portable_available\":true", portable
  end
end
