class Aya < Formula
  desc "Manage AYA profiles, files and custom sites"
  homepage "https://aya.is"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.4.0/aya-darwin-arm64.tar.gz"
      sha256 "a46be3f222d308ed86fb627f774fd7d9b4ad91e0968a0a6cffc5f715b3305f1c"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.4.0/aya-darwin-x64.tar.gz"
      sha256 "2b71098308396d6a203a1229c36196466567417029cab7f93e5d866fb30d4282"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.4.0/aya-linux-arm64.tar.gz"
      sha256 "4a53f16475f64ad633b0e04013ad0bcbdc21feea56d8f20994fdbf33fc1f1ff3"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.4.0/aya-linux-x64.tar.gz"
      sha256 "ec414e53d549213c5e56c455a4161283a751ce8e8ed47fac4db208318bff1925"
    end
  end

  def install
    bin.install "aya"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/aya --version").strip
  end
end
