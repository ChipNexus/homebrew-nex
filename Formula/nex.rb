class Nex < Formula
    desc "NEX CLI"
    homepage "https://chipnexus.ai/"
    version "5.95.2"
    license "Proprietary"
    
    SHA256_MACOS = "305806f6415fa6a2b6f6942072b0a73d49adb95d5d1b6cdc5d199d79237611a0"
    SHA256_LINUX = "44e50c067fb19f7970baba280e27a7aaae1bd8dde4f6e7c806bfdac8ceb0007b"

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