# typed: strict
# frozen_string_literal: true

# This file is generated from onwardpg release checksums. DO NOT EDIT.
class Onwardpg < Formula
  desc "Forward-only PostgreSQL schema-diff and migration planner"
  homepage "https://github.com/jokull/onwardpg"
  version "0.1.0-preview.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/jokull/onwardpg/releases/download/v0.1.0-preview.18/onwardpg_0.1.0-preview.18_darwin_amd64.tar.gz"
      sha256 "06dd3853b3f847a2f39c0ff84cdcca01f0ec561c07643a855f0fca18a62a5ab3"
      define_method(:install) do
        bin.install "onwardpg"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/jokull/onwardpg/releases/download/v0.1.0-preview.18/onwardpg_0.1.0-preview.18_darwin_arm64.tar.gz"
      sha256 "3ecfa4f941bb7c447bb750235980d975cdf879c6c07a50dc901be1c7e157f4f7"
      define_method(:install) do
        bin.install "onwardpg"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/jokull/onwardpg/releases/download/v0.1.0-preview.18/onwardpg_0.1.0-preview.18_linux_amd64.tar.gz"
      sha256 "94d68c5ac93c2164b6ee58750c1a8e8b2af4cda3e773f53434d11d6cb293ff67"
      define_method(:install) do
        bin.install "onwardpg"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/jokull/onwardpg/releases/download/v0.1.0-preview.18/onwardpg_0.1.0-preview.18_linux_arm64.tar.gz"
      sha256 "2ac0af4f36b440fc2eb41a068d85c4df26bd136f4a1e7ca7af7814e056040ef3"
      define_method(:install) do
        bin.install "onwardpg"
      end
    end
  end

  test do
    assert_match '"version":"v0.1.0-preview.18"', shell_output("#{bin}/onwardpg version")
  end
end
