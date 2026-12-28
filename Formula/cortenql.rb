class Cortenql < Formula
  desc "Create CortenQL services and add modules to them"
  homepage "https://cortenql.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.3.0/cortenql-aarch64-apple-darwin.tar.gz"
      sha256 "052dc9b64270901819e105e351ff28a3b95c582ffdc8f043666e23bebce7e273"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.3.0/cortenql-x86_64-apple-darwin.tar.gz"
      sha256 "712d77ad87c061c4d80ef04e74326e47e6bdee5fda9812e3ed088f311fc701fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.3.0/cortenql-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5992e6b8f8772c28312896af79f43602699e658ce1068257c380a9ec7715d3b"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.3.0/cortenql-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bcd2dcd9ecc2e933aace1e46d117a4b7577ed247e81a6b77a42276d0042f0a7"
    end
  end

  def install
    bin.install "cortenql"
  end

  test do
    system bin/"cortenql", "new", "my-app"
    assert_path_exists testpath/"my-app/Cargo.toml"
  end
end
