cask "then" do
  version "1.4.10"
  sha256 "d4acaae4b3309edb469eb24c1a637a3b0e8c2bae53bd752834958093f03793f2"

  url "https://github.com/SaranH8/homebrew-then/releases/download/v#{version}/THEN-v#{version}.dmg"
  name "THEN"
  desc "Auto-fixes Thai/English wrong-keyboard-layout typing as you type"
  homepage "https://cathunters.com/hub"

  app "THEN.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/THEN.app"]
  end

  caveats <<~EOS
    THEN needs two permissions before it can fix typing. If either
    is missing, THEN's menu shows "Permissions: Action Needed" —
    click it and use each row's button to grant, or grant manually:
      System Settings -> Privacy & Security -> Accessibility
        (shown as "Device Control and Data Access" on newer macOS)
        -> turn THEN on
      System Settings -> Privacy & Security -> Input Monitoring
        -> turn THEN on (if THEN is listed there)

    Upgrading from 1.4.5 or earlier: the code-signing identity
    changed in 1.4.6, so remove THEN from both lists above and re-add
    it once. From 1.4.6 on the signature is stable, so later upgrades
    keep both grants -- no need to remove and re-add again.

    A license is required: open THEN's menu, choose "Activate…", and
    enter the license email + serial key you received from Saran.
  EOS
end
