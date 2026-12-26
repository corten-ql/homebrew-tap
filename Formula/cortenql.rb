class Cortenql < Formula
  desc "Create CortenQL services and add modules to them"
  homepage "https://cortenql.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.2.0/cortenql-aarch64-apple-darwin.tar.gz"
      sha256 "738855f6b95b151b9149735647f861a3f0219dcec2e90edd65687f259f6968db"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.2.0/cortenql-x86_64-apple-darwin.tar.gz"
      sha256 "63c57ff4751b7896f603dd322a225eb013aaf35f4000369f33dff4b54877d855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.2.0/cortenql-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5515a5b09e83db33aae3465e6c45f324a49d7abd0275a5e721e9c3a288092184"
    end
    on_intel do
      url "https://github.com/corten-ql/cortenql/releases/download/v0.2.0/cortenql-x86_64-unknown-linux-musl.tar.gz"
      sha256 "853ad7631f349562f57c0a1df5bd6d26ad4a2cd17327038777f891248e3d6e03"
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
