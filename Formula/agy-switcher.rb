class AgySwitcher < Formula
  desc "Pure-local CLI account switcher for Google Antigravity Desktop"
  homepage "https://github.com/ParsifalC/agy-switcher"
  version "0.4.1"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.1/agy-switcher-macos-arm64.tar.gz"
      sha256 "9057df3078a22db449613540d474c0349dfe997d282284e3b6bd541bf6cb8f8c"
    else
      url "https://github.com/ParsifalC/agy-switcher/releases/download/v0.4.1/agy-switcher-macos-x86_64.tar.gz"
      sha256 "37d6d63b72e7602926699e0d7d8f209cbef55e0461a5eb35bd9bb687e6a4322a"
    end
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
