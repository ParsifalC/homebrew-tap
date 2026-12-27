class AgySwitcher < Formula
  desc "Pure-local CLI account switcher for Google Antigravity Desktop"
  homepage "https://github.com/ParsifalC/agy-switcher"
  version "0.4.3"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.3/agy-switcher-macos-arm64.tar.gz"
    sha256 "2cdadba0dd0efcc71bc61964fcbd12be4d6be97dd830771532ec9ebef6f18ed4"
  else
    url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.3/agy-switcher-macos-x86_64.tar.gz"
    sha256 "35d79b9c802da3f8a437e4f662a0a43b55db2047ddff7e09180c39a9ceadd228"
  end

  def install
    bin.install "agy-switcher"
  end

  def caveats
    <<~EOS
      Quick start:
        agy-switcher save "Personal"
        agy-switcher add "Work"
        agy-switcher switch "Personal"

      Use `agy-switcher add` instead of clicking Sign out in Antigravity so your previous refresh token is not revoked.
    EOS
  end

  test do
    assert_match "agy-switcher", shell_output("#{bin}/agy-switcher --help")
  end
end
