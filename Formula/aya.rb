class Aya < Formula
  desc "Manage AYA profiles, files and custom sites"
  homepage "https://aya.is"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.3.0/aya-darwin-arm64.tar.gz"
      sha256 "39d7a5cdb5b1c4089a252998a6a030dce8df55c29489e30b987d5fb92fe6d6e8"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.3.0/aya-darwin-x64.tar.gz"
      sha256 "fc7cdff5f701d46e8f66e1b9ffb80cac50a716c4a0319385726a2220ca875281"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.3.0/aya-linux-arm64.tar.gz"
      sha256 "495fa04389017368aaff8debf3add5793107fca3037c61598637fd8d953f05aa"
    end
    on_intel do
      url "https://github.com/eser/aya.is/releases/download/aya-cli-v0.3.0/aya-linux-x64.tar.gz"
      sha256 "e60eb569f633b57d8f80a5b54428acdaeaf9ef3adbb4b691891258249b55abe5"
    end
  end

  def install
    bin.install "aya"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/aya --version").strip
  end
end
