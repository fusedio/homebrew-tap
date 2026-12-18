cask "fused-render" do
  version "0.9.32"
  sha256 "9b8c2a0d19a7d2d2b13ccbe8f9bb51dc7b9366fb9a24fd5f984402dbfae55e4c"

  url "https://d2ic19jpchjovp.cloudfront.net/fused-render-dmgs/FusedRender-#{version}.dmg"
  name "Fused Render"
  desc "Local file explorer with Python-powered interactive HTML views"
  homepage "https://www.fused.io/"

  livecheck do
    skip "No version listing available for private S3 bucket"
  end

  depends_on macos: :big_sur

  app "Fused Render.app"

  uninstall quit: "io.fused.render"
end
