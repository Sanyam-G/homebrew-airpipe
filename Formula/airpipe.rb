class Airpipe < Formula
  desc "Encrypted file transfer between devices via QR code"
  homepage "https://airpipe.sanyamgarg.com"
  url "https://github.com/Sanyam-G/Airpipe/archive/refs/tags/v4.3.0.tar.gz"
  sha256 "e02f852e4fec7e69c63721e407a55e8ea55fae429c20f1a989db4f5d7de164d5"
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
