# typed: false
# frozen_string_literal: true

class Xum < Formula
  desc "GPU-first multi-core media & AI engine written in Xu"
  homepage "https://github.com/xulang-org/xum"
  version "0.3.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.2/xum-v0.3.2-macos-arm64.tar.gz"
      sha256 "bab9518fa528eb93f2a331a66c5860205375e613a01c17f135f69b17514321d1"
    end

    on_intel do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.2/xum-v0.3.2-macos-x64.tar.gz"
      sha256 "9aa7d7294e0d53b376635610091e623a9c0a8683f9f571a9e39da244649130da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.2/xum-v0.3.2-linux-arm64.tar.gz"
      sha256 "cfd18c326824e8bc8330a4f72982217a79a4ead8c68a1ba6953ceee30dc030b4"
    end

    on_intel do
      url "https://github.com/xulang-org/xum/releases/download/v0.3.2/xum-v0.3.2-linux-x64.tar.gz"
      sha256 "2aaf5b5bcc6e6496d44c23c9588fcff15aaf8b2ad2e2b9a034da9299f0358e82"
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
