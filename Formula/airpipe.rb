class Airpipe < Formula
  desc "Encrypted file transfer between devices via QR code"
  homepage "https://airpipe.sanyamgarg.com"
  url "https://github.com/Sanyam-G/Airpipe/archive/refs/tags/v5.0.0.tar.gz"
  sha256 "07a2b092271defc57bf1bdaf44da90e2212f4a4aa2797987f3c6179be8d041ea"
  license "MIT"

  livecheck do
    url "https://github.com/Sanyam-G/Airpipe"
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.buildVersion=v#{version}"), "./cmd/airpipe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airpipe version")
  end
end
