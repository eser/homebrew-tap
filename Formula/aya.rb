class Aya < Formula
  desc "Manage AYA profiles, files and custom sites"
  homepage "https://aya.is"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.1.0/aya-darwin-arm64.tar.gz"
      sha256 "8bc31563622470c5dcba6baaf7360856b466b1f206cdf43bc3ea44ae383f5cec"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.1.0/aya-darwin-x64.tar.gz"
      sha256 "5c2564daf24b60b15558a4b431c90ee6f5493fc87cdc9de6f835e738cb5e6aba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.1.0/aya-linux-arm64.tar.gz"
      sha256 "a5dc7e48dac38f191cb27eab0e064bf83ba19e0f8e19ce38140f2fb828d9940a"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.1.0/aya-linux-x64.tar.gz"
      sha256 "6d1899d3db51d5e9f66fc78088c9c66aeaf10f7591e2b8d9c35b68363f5f501c"
    end
  end

  def install
    bin.install "aya"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/aya --version").strip
  end
end
