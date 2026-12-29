cask "chilli-terminal" do
  version "1.8.0"
  sha256 "523c702bb2df93141080f7876045f1117a7fb8f40cd92f9371bc8028b448e5b3"

  url "https://github.com/AbishekMahi/chilli-terminal/releases/download/v#{version}/Chilli-#{version}-mac-arm64.zip"
  name "Chilli Terminal"
  desc "Terminal that keeps coding agent sessions running and shows who needs you"
  homepage "https://github.com/AbishekMahi/chilli-terminal"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Chilli Terminal.app"

  # an app that is replaced or removed under its open window breaks that window
  uninstall_preflight_steps do
    run "/bin/sh",
        args: [
          "-c",
          "/usr/bin/pgrep -a -f \"^$1\"; [ $? -eq 1 ] && exit 0; " \
          "echo 'Chilli is running. Quit it first (your sessions keep running), " \
          "then run this again in another terminal.' >&2; exit 1",
          "sh",
          "{{appdir}}/Chilli Terminal.app/Contents/MacOS/Chilli",
        ]
  end

  zap trash: [
    "~/Library/Application Support/Chilli",
    "~/Library/Caches/io.github.abishekmahi.chilli",
    "~/Library/Preferences/io.github.abishekmahi.chilli.plist",
    "~/Library/WebKit/io.github.abishekmahi.chilli",
  ]

  caveats <<~EOS
    Chilli has no paid Apple signature, so macOS stops it the first time you open it.
    Open it once, then go to System Settings > Privacy & Security and click "Open Anyway".

    Sessions keep running after you quit Chilli. Before you uninstall or zap it,
    choose "Quit and End All Sessions" in Chilli.
  EOS
end
