class Loonfs < Formula
  desc "Durable filesystem built on object storage"
  homepage "https://github.com/loonfs/loonfs"
  url "https://github.com/loonfs/loonfs/releases/download/v0.6.1/loonfs-aarch64-apple-darwin.tar.gz"
  sha256 "cf5c0bd181f010a5f4c27878169671992de3943b16ac3d3e20355c430248bf7b"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/loonfs/loonfs/releases/download/v0.6.1/loonfs-x86_64-apple-darwin.tar.gz"
      sha256 "3d60514b6e1da241692777606092e790b2a1b607dcce1293831cc58a267d8a26"
    end
  end

  def install
    bin.install "loonfs"
    generate_completions_from_executable(bin/"loonfs", "completion", shell_parameter_format: "--shell=")
    pkgshare.install "README.md", "LICENSE", "VERSION"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loonfs version")
  end
end
