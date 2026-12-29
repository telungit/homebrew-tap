cask "crisp" do
  version "1.8.2.1"
  sha256 "25eafc97a1d3dd8f93d06b6f4e7c54bc02b268edffe9d4a4876d03769ca99e38"

  url "https://github.com/telungit/homebrew-tap/releases/download/crisp-v#{version}/Crisp.dmg"
  name "Crisp"
  desc "Menu bar display manager with event-tap and display performance fixes"
  homepage "https://github.com/didriksg/Crisp"

  depends_on macos: :sonoma

  app "Crisp.app"
  binary "#{appdir}/Crisp.app/Contents/MacOS/crispctl"

  preflight_steps do
    run "/usr/bin/pkill",
        args:         ["-x", "Crisp"],
        must_succeed: false
  end

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Crisp.app"]
  end

  uninstall quit: "com.crisp.app"

  zap trash: [
    "~/Library/Application Support/Crisp",
    "~/Library/Caches/com.crisp.app",
    "~/Library/HTTPStorages/com.crisp.app",
    "~/Library/Preferences/com.crisp.app.plist",
  ]

  caveats <<~EOS
    Upgrade custom Crisp builds via Homebrew:
      brew update && brew upgrade --cask telungit/tap/crisp
  EOS
end
