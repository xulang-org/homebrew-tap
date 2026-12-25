# typed: false
# frozen_string_literal: true

class Xu < Formula
  desc "Systems language with inferred ownership, zero GC, and M:N concurrency"
  homepage "https://xulang.org"
  version "0.20.25"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/xulang-org/xu/releases/download/v0.20.25/xu-v0.20.25-macos-arm64.tar.gz"
      sha256 "23b9cf1a3199bc5ab0ba4a8f814887c5662630752466b8b4fc8d9bb31df24d36"
    end

    on_intel do
      url "https://github.com/xulang-org/xu/releases/download/v0.20.25/xu-v0.20.25-macos-x64.tar.gz"
      sha256 "d2bfd9c55d3baa90fafcbd6c6c85a2c5adc2fad1309df20a8c80bc3d0147e115"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xulang-org/xu/releases/download/v0.20.25/xu-v0.20.25-linux-arm64.tar.gz"
      sha256 "f781a829e428a2b5cefd27e4621aee5965386097e01e716a52ab97d7e91c79ad"
    end

    on_intel do
      url "https://github.com/xulang-org/xu/releases/download/v0.20.25/xu-v0.20.25-linux-x64.tar.gz"
      sha256 "665dd633b96c7be8cbd4232d2aca7081f74561608b96c6b4709a77580ecc5d7b"
    end
  end

  def install
    libexec.install "bin", "src", "packages", "include", "VERSION", "TARGET", "bundle.json"
    %w[editors examples env.sh].each do |entry|
      libexec.install entry if File.exist?(entry)
    end
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    include.install_symlink libexec/"include/xu_native.h" if (libexec/"include/xu_native.h").exist?

    # Use exec wrapper scripts instead of symlinks so argv[0] resolves to
    # #{libexec}/bin/xu and auto-discovers #{libexec}/src without XU_ROOT.
    %w[
      xu
      xu-desktop
      xu-doc
      xu-doctor
      xu-fmt
      xu-lsp
      xu-map
      xu-native
      xu-phone
      xu-setup
      xu-update
      xu-xacp
    ].each do |tool|
      tool_path = libexec/"bin"/tool
      bin.write_exec_script tool_path if tool_path.exist?
    end
  end

  def caveats
    <<~EOS
      The full Xu SDK (bin/, src/, packages/, include/, editors/, examples/) is
      installed under:
        #{opt_libexec}

      `xu` automatically detects XU_ROOT and XU_STDLIB_ROOT without extra
      environment variables.

      For Homebrew-managed installations, upgrade with:
        brew upgrade xulang-org/tap/xu
      instead of `xu update`.
    EOS
  end

  test do
    ENV.delete("XU_ROOT")
    ENV.delete("XU_STDLIB_ROOT")

    assert_match version.to_s, shell_output("#{bin}/xu --version")

    inventory = shell_output("#{bin}/xu version --all")
    assert_match version.to_s, inventory
    assert_match (libexec/"src").to_s, inventory
    %w[
      xu-fmt
      xu-doc
      xu-map
      xu-doctor
      xu-desktop
      xu-phone
      xu-native
      xu-xacp
      xu-lsp
      xu-setup
      xu-update
    ].each do |sibling|
      assert_match(/#{Regexp.escape(sibling)}\s+ok\b/, inventory)
    end

    %w[
      xu-fmt
      xu-doc
      xu-doctor
      xu-lsp
      xu-map
      xu-native
      xu-xacp
      xu-desktop
      xu-phone
    ].each do |tool|
      assert_match version.to_s, shell_output("#{bin}/#{tool} --version")
    end

    (testpath/"hello.xu").write <<~XU
      @main

      fn main() {
          println("hello from homebrew xu")
      }
    XU
    system bin/"xu", "build", "hello.xu", "-o", "hello"
    assert_equal "hello from homebrew xu\n", shell_output("./hello")
  end
end
