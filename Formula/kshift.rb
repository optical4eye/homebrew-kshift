class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.2/kshift-v0.3.2-macos-aarch64.tar.gz"
    sha256 "521ad2dabf21bf2ce9dce6b1fdf6da6aa0f9a3c1de824364c8c6123acac3c629"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.3.2/kshift-v0.3.2-macos-x86_64.tar.gz"
    sha256 "fb80cbcccd5ba16b0c0d910fa310f3d90d819376b0092c1af267ea1d94863200"
  end

  version "0.3.2"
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
