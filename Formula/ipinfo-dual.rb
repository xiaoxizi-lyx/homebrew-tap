class IpinfoDual < Formula
  desc "Dual-source IP lookup CLI comparing iplark and IPinfo Lite (based on ipinfo/cli)"
  homepage "https://github.com/xiaoxizi-lyx/cli"
  version "3.3.4-dual"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_arm64.tar.gz"
      sha256 "1f91b5f7a2609bdf326d6f6f9b7bf38f78939a5720d7c6679fc13ac48781d8af"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_amd64.tar.gz"
      sha256 "e9e0bf513a04472f297e1ce9b589f83382794e1876d5d1ba3ad7b804731b6b14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_arm64.tar.gz"
      sha256 "608a669a44fe16082ea16f2b7dfd752a5b1733a44900fbbe6384e2d8bd7e3dfc"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_amd64.tar.gz"
      sha256 "9b9f62fa4d22df36c4115fe965e596685ba2141ab346883feeeaa7b1f8208c1e"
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
