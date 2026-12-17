cask "notepadplus" do
  version "1.1.0"
  sha256 "c6e8f871028b78763149b2718fb6f63c64e6dbb47e2f3fb19ac6bfd76539a19c"

  url "https://github.com/sasca37/notepadplus/releases/download/v#{version}/NotepadPlus-#{version}.zip"
  name "NotepadPlus"
  desc "Notepad++ style text editor with working Korean input and session restore"
  homepage "https://github.com/sasca37/notepadplus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "NotepadPlus.app"

  # 애플 공증(유료 개발자 계정)을 받지 않은 앱이라, 내려받은 표시(격리 속성)를 지워야 첫 실행 때 막히지 않는다.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/NotepadPlus.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/NotepadPlus",
    "~/Library/Preferences/local.notepadplus.editor.plist",
  ]
end
