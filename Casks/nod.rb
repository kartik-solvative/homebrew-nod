cask "nod" do
  version "1.0.0"
  sha256 "REPLACE_WITH_ACTUAL_SHA256"

  url "https://github.com/kartik-solvative/nod/releases/download/v#{version}/Nod-#{version}.dmg"
  name "Nod"
  desc "Native macOS notifications for Claude Code permission prompts — Never Off Duty"
  homepage "https://github.com/kartik-solvative/nod"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Nod.app"

  postflight do
    # Install bridge script
    bridge_dir = "#{Dir.home}/Library/Application Support/Nod"
    FileUtils.mkdir_p(bridge_dir)

    bridge_src = "#{appdir}/Nod.app/Contents/Resources/nod-bridge.sh"
    bridge_dst = "#{bridge_dir}/nod-bridge"

    if File.exist?(bridge_src)
      FileUtils.cp(bridge_src, bridge_dst)
      FileUtils.chmod(0o755, bridge_dst)
    end
  end

  uninstall quit: "com.nod.app"

  zap trash: [
    "~/Library/Application Support/Nod",
    "~/Library/Preferences/com.nod.app.plist",
    "~/Library/Caches/com.nod.app",
  ]
end
