cask "telunkey" do
  version "2.2.25"
  sha256 "b26175212e05043960a0b48f177fde528b7630f935a8a141f3d8b93d71ec984a"

  url "https://github.com/telungit/TelunKey/releases/download/v#{version}/TelunKey.dmg"
  name "TelunKey"
  desc "Global hotkey launcher and window switcher"
  homepage "https://github.com/telungit/TelunKey"

  auto_updates true
  depends_on macos: :sonoma

  app "TelunKey.app"

  preflight_steps do
    run "/usr/bin/pkill",
        args:         ["-x", "TelunKey"],
        must_succeed: false
  end

  # 当前发行包尚未经过 Apple 公证，仅移除隔离标记。
  # 步骤块在 InstallSteps DSL 上下文中求值，路径改用 {{appdir}} 模板令牌展开。
  # 步骤在沙箱内执行，无法连接 LaunchServices，因此不在此处自动启动应用；
  # 升级时由 Homebrew 自身的 "Reopening application(s) closed during upgrade" 负责拉起。
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/TelunKey.app"]
  end

  uninstall quit: "com.telunkey.TelunKey"

  caveats <<~EOS
    Launch TelunKey to open the setup wizard:
      open -a TelunKey

    On first launch, grant permission in System Settings > Privacy & Security:
      - macOS 27.3+: System & App Protection Override (choose Override System Protections)
      - Earlier macOS: Accessibility
      - Optional: Screen & System Audio Recording (for live window thumbnails)
  EOS
end
