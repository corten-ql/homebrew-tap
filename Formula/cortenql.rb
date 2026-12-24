class Cortenql < Formula
  desc "Create CortenQL services and add modules to them"
  homepage "https://cortenql.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.1.0/cortenql-aarch64-apple-darwin.tar.gz"
      sha256 "d5f4711a192de7dd8c2ae6d21979c0e38eda48ed0e31936354b2727404bfa69c"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.1.0/cortenql-x86_64-apple-darwin.tar.gz"
      sha256 "d8f41ffa1712059786c2ab0cd38c0f1076b4453802dda35bb71608e3f7f7f26f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.1.0/cortenql-aarch64-unknown-linux-musl.tar.gz"
      sha256 "be8cbbf7aa6e89a7e8e13f889fc7ea4dc9b1ea263c2540bce463d1da8971c633"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.1.0/cortenql-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92ae2370e931c6bbdb6f5564822e420a3c3ebc1e2576d1aaca59cf14f0ea8d10"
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
