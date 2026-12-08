class Airpipe < Formula
  desc "Encrypted file transfer between devices via QR code"
  homepage "https://airpipe.sanyamgarg.com"
  url "https://github.com/Sanyam-G/Airpipe/archive/refs/tags/v5.2.0.tar.gz"
  sha256 "35b02d85208936893214b9cb3d0d03b6e54e5e33e42991b36166d2e9994b6731"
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
