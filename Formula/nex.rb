class Nex < Formula
    desc "NEX CLI"
    homepage "https://chipnexus.ai/"
    version "5.89.11"
    license "Proprietary"
    
    SHA256_MACOS = "f480d62d9526d40997cec6046895f7cab5369488edd0aa8c8c2edf49445b62e4"
    SHA256_LINUX = "f362e12d124ce110f1e7d33ab18ddd501c750fa7b05d3fbb112d6f3d526aaacf"

    on_macos do
        on_arm do
            url "https://github.com/ChipNexus/homebrew-nex/releases/download/v#{version}/nex_v#{version}_macos_arm64.tar.gz"
            sha256 SHA256_MACOS
        end
    end
    on_linux do
        on_intel do
            url "https://github.com/ChipNexus/homebrew-nex/releases/download/v#{version}/nex_v#{version}_linux_amd64.tar.gz"
            sha256 SHA256_LINUX
        end
    end

    def install
        bin.install "nex"
    end
    
    test do
        system "#{bin}/nex", "--version"
    end
end