class IpinfoDual < Formula
  desc "Dual-source IP lookup CLI comparing iplark and IPinfo Lite (based on ipinfo/cli)"
  homepage "https://github.com/xiaoxizi-lyx/cli"
  version "3.3.4-dual"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_arm64.tar.gz"
      sha256 "95ff489ab5306ad8c606ce5a339bf7b62843d7cd38978ef62d2e7279ddc20d8f"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_darwin_amd64.tar.gz"
      sha256 "4411ecb26feafc4c65b17b2b5ce34a198b8642bbc161810aa5dae44b4887c4d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_arm64.tar.gz"
      sha256 "f0cb5f7417c4bd52ea3a6385f94a6e0670985c38bb15bed3c6452ed7e067d7ed"
    end
    on_intel do
      url "https://github.com/xiaoxizi-lyx/cli/releases/download/ipinfo-3.3.4-dual/ipinfo_3.3.4-dual_linux_amd64.tar.gz"
      sha256 "60980e775d601f60ff243251b0fe71e31c3121eb31472ebfdd29dc65253aac8b"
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
