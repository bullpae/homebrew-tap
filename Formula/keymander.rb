# 자동 생성 파일 — 직접 수정하지 마세요.
# bullpae/keymander의 scripts/gen-homebrew-formula.sh가 릴리스마다 갱신합니다.
class Keymander < Formula
  desc "Keyboard-driven cross-platform launcher (TUI + desktop + key-remap daemon)"
  homepage "https://github.com/bullpae/keymander"
  version "0.22.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bullpae/keymander/releases/download/v0.22.2/keymander-portable-aarch64-apple-darwin.tar.gz"
      sha256 "79529f2b2674732363ba8da00ba71211b30da8bfe30d72c1b802b9eeab5d9347"
    end
    on_intel do
      url "https://github.com/bullpae/keymander/releases/download/v0.22.2/keymander-portable-x86_64-apple-darwin.tar.gz"
      sha256 "274a64cba9d3e3afa4338be68a08700eb168dc431a0c0e5e7e536ff1dacc5ba4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bullpae/keymander/releases/download/v0.22.2/keymander-portable-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6034083637aab3c5aa9ff95e1e5d6757c54e3314cd05e031b28286a2ace6dfc"
    end
  end

  def install
    bin.install "kmd", "kmd-desktop", "kmd-daemon"
    pkgshare.install "kmd-data/config.toml" => "config.example.toml"
  end

  def caveats
    config_dir = OS.mac? ? "~/Library/Application Support/kmd" : "~/.config/kmd"
    <<~TEXT
      기본 설정으로 바로 동작합니다. 번들 예시 설정에서 시작하려면:
        mkdir -p "#{config_dir}"
        cp "#{opt_pkgshare}/config.example.toml" "#{config_dir}/config.toml"

      키 리맵 데몬을 쓰려면: kmd daemon start
      macOS에서는 시스템 설정 → 개인정보 보호 및 보안에서
      손쉬운 사용/입력 모니터링 권한을 kmd-daemon에 허용해야 합니다.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kmd --version")
  end
end
