class Tonari < Formula
  desc "Bash-compatible shell with interactive history and completion"
  homepage "https://github.com/sanohiro/tonari-shell"
  url "https://github.com/sanohiro/tonari-shell/releases/download/v0.2.5/tonari-0.2.5-macos-arm64.tar.gz"
  version "0.2.5"
  sha256 "aa4a08440d636e7b1c77ece59ea050ad5b8ff5e9baabff237c11e60a3065b9f8"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    libexec.install "libexec/tonari"
    pkgshare.install "notices"
    bin.install_symlink libexec/"tonari/bash" => "tonari"
  end

  test do
    assert_equal "tonari 0.2.5", shell_output("#{bin}/tonari --version").strip
    assert_equal "42", shell_output("#{bin}/tonari --noprofile --norc -c 'echo $((6*7))'").strip
  end
end
