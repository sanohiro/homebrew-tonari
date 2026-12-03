class Tonari < Formula
  desc "Bash-compatible shell with interactive history and completion"
  homepage "https://github.com/sanohiro/tonari-shell"
  url "https://github.com/sanohiro/tonari-shell/releases/download/v0.2.1/tonari-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "0ab432924047281e4377a7d776cc7708012c95742b44e32e293e186667df0544"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    libexec.install "libexec/tonari"
    pkgshare.install "notices"
    bin.install_symlink libexec/"tonari/bash" => "tonari"
  end

  test do
    assert_equal "tonari 0.2.1", shell_output("#{bin}/tonari --version").strip
    assert_equal "42", shell_output("#{bin}/tonari --noprofile --norc -c 'echo $((6*7))'").strip
  end
end
