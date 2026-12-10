class SwiftuiPreviewCli < Formula
  desc "Signed native macOS CLI for rendering headless SwiftUI #Preview snapshots via Xcode MCP"
  homepage "https://github.com/appcoda/swiftui-preview-cli"
  url "https://github.com/appcoda/swiftui-preview-cli/releases/download/v1.0.0/swiftui-preview-cli-v1.0.0-macos-universal.tar.gz"
  sha256 "60b5a557390a159921e751b6247db6de5bef438d0124f1fe832f7eab75119516"
  version "1.0.0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "swiftui-preview-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swiftui-preview-cli --version")
  end
end
