class Aya < Formula
  desc "Manage AYA profiles, files and custom sites"
  homepage "https://aya.is"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.2.0/aya-darwin-arm64.tar.gz"
      sha256 "56eef43b2ed7ad1c85bea12ae51bd91ce573ea9131145406c334df98c613662c"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.2.0/aya-darwin-x64.tar.gz"
      sha256 "43ed235594fabe727d3e1688e5e119ae5056658b3aea1107fa105eae599110c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.2.0/aya-linux-arm64.tar.gz"
      sha256 "539c99478e8cdb1038450ccec4d8d7b23b8e8268fbfbbc693dca1c4a96e03f68"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.2.0/aya-linux-x64.tar.gz"
      sha256 "e053b80da4537812ff94976fa13f25195927e82f5851bc2c3693ab4c57c85d1c"
    end
  end

  def install
    bin.install "aya"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/aya --version").strip
  end
end
