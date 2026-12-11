class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.4/kshift-v0.3.4-macos-aarch64.tar.gz"
    sha256 "a861b41b4fdf668e975fdbb7d21debd57f90c26fd73480d78f4bb6d975f2b0ed"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.4/kshift-v0.3.4-macos-x86_64.tar.gz"
    sha256 "7e346590ed2d91fb657ea17d642b66f650753d93a07b4c80dbe4c7a093e59ec0"
  end

  version "0.3.4"
  license "MIT"

  depends_on :macos

  def install
    bin.install "kshift"
    prefix.install "LICENSE"
    generate_completions_from_executable(bin/"kshift", "completion")
  end

  test do
    assert_equal "kshift #{version}", shell_output("#{bin}/kshift --version").strip
  end
end
