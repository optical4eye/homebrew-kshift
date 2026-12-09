class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.2.0/kshift-v0.2.0-macos-aarch64.tar.gz"
    sha256 "fc3e1fc314b3ebb59a8773d2c89bc99b71edec699e95b0a691f888347ef92d5f"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.2.0/kshift-v0.2.0-macos-x86_64.tar.gz"
    sha256 "c968284f2ab54fc6b3f3080f6b9f4314d45de097a2a0e2a5f86a651c68fe5d32"
  end

  version "0.2.0"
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
