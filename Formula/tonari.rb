class Tonari < Formula
  desc "Bash-compatible shell with interactive history and completion"
  homepage "https://github.com/sanohiro/tonari-shell"
  url "https://github.com/sanohiro/tonari-shell/releases/download/v0.2.9/tonari-0.2.9-macos-arm64.tar.gz"
  version "0.2.9"
  sha256 "ff2f2d34b536b3feb2797abd3daa8b501fd222f479257b0f0b08901b6da92bb4"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    libexec.install "libexec/tonari"
    pkgshare.install "notices"
    bin.install_symlink libexec/"tonari/bash" => "tonari"
  end

  test do
    assert_equal "tonari 0.2.9", shell_output("#{bin}/tonari --version").strip
    assert_equal "42", shell_output("#{bin}/tonari --noprofile --norc -c 'echo $((6*7))'").strip
  end
end
