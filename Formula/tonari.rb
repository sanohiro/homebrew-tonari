class Tonari < Formula
  desc "Bash-compatible shell with interactive history and completion"
  homepage "https://github.com/sanohiro/tonari-shell"
  url "https://github.com/sanohiro/tonari-shell/releases/download/v0.2.2/tonari-0.2.2-macos-arm64.tar.gz"
  version "0.2.2"
  sha256 "0b2dc6594115ce1d3f6731a46437c226c6c6a34366f3427099a76c51d1c8443f"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    libexec.install "libexec/tonari"
    pkgshare.install "notices"
    bin.install_symlink libexec/"tonari/bash" => "tonari"
  end

  test do
    assert_equal "tonari 0.2.2", shell_output("#{bin}/tonari --version").strip
    assert_equal "42", shell_output("#{bin}/tonari --noprofile --norc -c 'echo $((6*7))'").strip
  end
end
