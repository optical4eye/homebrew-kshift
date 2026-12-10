class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.0/kshift-v0.3.0-macos-aarch64.tar.gz"
    sha256 "df10d3736ea648bf73de34c1193fedf2c8a1ee3331b6d78d8226993669e5a199"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.0/kshift-v0.3.0-macos-x86_64.tar.gz"
    sha256 "e650587da3632e1104470eedde1b6761195d35b2f756d793e50ad4380f4c5cee"
  end

  version "0.3.0"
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
