# The cask the Publish workflow writes into FunDrivenDev/homebrew-tap, with its version and
# sha256 filled in.
cask "memo" do
  version "0.3.10"
  sha256 "8488c1ab3a6f0c6ad5f5c1d740c52558c96cec56ac1157e126cf9903d89d3505"

  url "https://github.com/FunDrivenDev/homebrew-tap/releases/download/memo-#{version}/memo-#{version}-macos-arm64.zip"
  name "memo"
  desc "Keyboard-driven reader for the plans and reports Claude Code writes"
  homepage "https://github.com/FunDrivenDev/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "memo.app"

  # memo is ad-hoc signed, not signed with a Developer ID, so Gatekeeper would refuse
  # to open it while it carries the quarantine flag of the download.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/memo.app"]
  end

  zap trash: [
    "~/Library/Caches/dev.rlvdx.memo",
    "~/Library/WebKit/dev.rlvdx.memo",
  ]
end
