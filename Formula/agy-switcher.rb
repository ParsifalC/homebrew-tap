class AgySwitcher < Formula
  desc "Pure-local CLI account switcher for Google Antigravity Desktop"
  homepage "https://github.com/ParsifalC/agy-switcher"
  version "0.4.2"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.2/agy-switcher-macos-arm64.tar.gz"
    sha256 "5db0391e576b231e4a896ab195c476f4f79f2440d1cb4d769e8a94105a279b7b"
  else
    url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.2/agy-switcher-macos-x86_64.tar.gz"
    sha256 "61db354bc00aa31f2a248be92cd815ffd76086df1723ddba9a1a347a1d64417c"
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
