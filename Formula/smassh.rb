class Smassh < Formula
  include Language::Python::Virtualenv

  desc "TUI based typing test application inspired by MonkeyType"
  homepage "https://github.com/kraanzu/smassh"
  url "https://github.com/kraanzu/smassh/archive/refs/tags/v3.2.1.tar.gz"
  sha256 "29550e1dd204ccf93a9f314bbf7b8977a6a8b1f3fb33a808b43420ca935e8bc4"
  license "GPL-3.0-only"

  depends_on "python@3.12"

  def install
    virtualenv = virtualenv_create(libexec, "python3.12")
    virtualenv.pip_install_and_link buildpath
  end

  test do
    output = shell_output("#{bin}/smassh --help")
    assert_match "smassh", output.downcase
  end
end
