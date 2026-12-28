class Tql < Formula
  desc "Database client for the terminal"
  homepage "https://github.com/VheissuLabs/tql"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VheissuLabs/tql/releases/download/v0.18.0/tql-macos-aarch64"
      sha256 "575466d318d26211a4c8b185e78f8b8be42af460091758b8cfe89300bb61ea2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VheissuLabs/tql/releases/download/v0.18.0/tql-linux-aarch64"
      sha256 "4b8fb4d2299f7a7dcfe0320786d10e423ffaaba07911cf9079e21ba5f4769f60"
    end
    on_intel do
      url "https://github.com/VheissuLabs/tql/releases/download/v0.18.0/tql-linux-x86_64"
      sha256 "65b37a5aa83801ed9c103ab56876af5e0dfe10443ce83f53426f5790c6f40e8f"
    end
  end

  def install
    bin.install Dir["tql-*"].first => "tql"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tql --version")
  end
end
