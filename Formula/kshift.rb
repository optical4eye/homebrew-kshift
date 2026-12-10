class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.3/kshift-v0.3.3-macos-aarch64.tar.gz"
    sha256 "7a295829ba0196fc6348a4a08f0e91960ebf604b3861c686b22c4bb603fe066a"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.3/kshift-v0.3.3-macos-x86_64.tar.gz"
    sha256 "3ad053d2948e168be602971adc8494cd0f62257042846023c8eed25c92b51c26"
  end

  version "0.3.3"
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
