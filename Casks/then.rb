cask "then" do
  version "1.4.3"
  sha256 "3607b8418903f34e7544bda6c049ca6bbbd0a110115d089f2108a6b71477cad2"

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

    THEN is ad-hoc signed and the signature changes every build, so
    after each upgrade macOS treats it as a new app: re-check both
    toggles if THEN stops correcting.

    A license is required: open THEN's menu, choose "Activate…", and
    enter the license email + serial key you received from Saran.
  EOS
end
