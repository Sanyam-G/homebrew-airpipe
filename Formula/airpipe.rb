class Airpipe < Formula
  desc "Encrypted file transfer between devices via QR code"
  homepage "https://airpipe.sanyamgarg.com"
  url "https://github.com/Sanyam-G/Airpipe/archive/refs/tags/v4.4.0.tar.gz"
  sha256 "4b7997a1ebff6d1cd57bc2828ae0137a489b483c259f263b75fbf37cc75f326f"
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
