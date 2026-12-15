{
  description = "Terraform devShell (version pinned, pre-HCSEC-2026-64)";

  # HashiCorp CI 侵害 (HCSEC-2026-64, 2026-12-05) に伴い、nixpkgs を侵害前の
  # コミットに固定する。terraform 1.14.4 / terraform-ls 0.38.3 が入るリビジョン。
  # nixos-unstable に追従しない。HashiCorp が安全版を公表し検証できるまで動かさない。
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      # 固定したい terraform。nixpkgs が別版になったら評価時に落とす。
      terraformVersion = "1.14.4";
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            # terraform は BUSL-1.1 (unfree)
            config.allowUnfree = true;
          };
        in
        assert pkgs.terraform.version == terraformVersion;
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              terraform
              terraform-ls
            ];

            shellHook = ''
              # プラグインキャッシュ。毎回 provider を落とし直さない。
              export TF_PLUGIN_CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/terraform-plugins"
              mkdir -p "$TF_PLUGIN_CACHE_DIR"
            '';
          };
        }
      );
    };
}
