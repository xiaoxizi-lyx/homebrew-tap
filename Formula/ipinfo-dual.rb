class IpinfoDual < Formula
  desc "Dual-source IP lookup CLI comparing iplark and IPinfo Lite (based on ipinfo/cli)"
  homepage "https://github.com/xiaoxizi-lyx/cli"
  version "3.3.4-dual"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_arm64.tar.gz"
      sha256 "65341650016a0d65601253eae4874da37599ae4ba0c9383a086b33bb5c94fc84"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_amd64.tar.gz"
      sha256 "f47faab0c54079d5a1c76a77e3996565ef175e71820c729487423849ecff0c76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_arm64.tar.gz"
      sha256 "65b2bd00d25a8689a8553247aae1ff65bb805804408913a6b293693d6091024b"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_amd64.tar.gz"
      sha256 "966798b86670327d703a23e8711cce2a1f1b68b7dbda07d9a7d6df8c3cd3bf65"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "ipinfo_#{version}_#{os}_#{arch}" => "ipinfo-dual"
  end

  def caveats
    <<~EOS
      Set these environment variables (or run `ipinfo-dual config ...`) before querying iplark:
        export IPLARK_API_URL="https://your-iplark-endpoint.example.com"
        export IPLARK_KEY="your_iplark_token"
        export IPINFO_KEY="your_ipinfo_lite_token"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ipinfo-dual version")
  end
end
