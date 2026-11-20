class Airpipe < Formula
  desc "Encrypted file transfer between devices via QR code"
  homepage "https://airpipe.sanyamgarg.com"
  url "https://github.com/Sanyam-G/Airpipe/archive/refs/tags/v5.1.0.tar.gz"
  sha256 "0d7e7d7537f69189c712ce570f8d09432e16da7c6bfb32fc00d4b5a98adfa362"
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
