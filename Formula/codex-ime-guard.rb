class CodexImeGuard < Formula
  desc "IME guard for using Codex CLI Vim mode on macOS"
  homepage "https://github.com/ItsukiYoshida/codex-ime-guard"
  url "https://github.com/ItsukiYoshida/codex-ime-guard/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0be0b6c10125e7c4d088e50e328075048967a7a21ee4afa7f4359aaa8e785b72"
  license "MIT"

  depends_on xcode: :build

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--package-path", "platforms/macos"
    bin.install "platforms/macos/.build/release/codex-ime-guard"
  end

  service do
    run [opt_bin/"codex-ime-guard"]
    keep_alive true
    environment_variables CODEX_IME_GUARD_ASCII_SOURCE: "com.apple.keylayout.ABC"
    log_path var/"log/codex-ime-guard.log"
    error_log_path var/"log/codex-ime-guard.err.log"
  end

  test do
    assert_equal "codex-ime-guard #{version}", shell_output("#{bin}/codex-ime-guard --version").strip
  end
end
