class Kshift < Formula
  desc "Terminal picker for Kubernetes contexts"
  homepage "https://github.com/optical4eye/kshift"

  if Homebrew::SimulateSystem.current_arch == :arm
    url "https://github.com/optical4eye/kshift/releases/download/v0.1.0/kshift-v0.1.0-macos-aarch64.tar.gz"
    sha256 "017c893fc434ae7b490d70b323c8c304171ef7371fd6412c8be0bccd01c9e2ba"
  else
    url "https://github.com/optical4eye/kshift/releases/download/v0.1.0/kshift-v0.1.0-macos-x86_64.tar.gz"
    sha256 "71e5e8b49b9905d9824c1760edb6ad5727b587ca399b6f3bfb7f48329b7b1690"
  end

  version "0.1.0"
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
