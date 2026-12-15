# Terraform devShell Template

HashiCorp CI 侵害 (HCSEC-2026-64, 2026-12-05) を受け、侵害前の nixpkgs
(`00c21e4`, 2026-02-04) に固定した terraform 環境。

| 同梱 | 版 |
|------|----|
| `terraform` | 1.14.4 (unfree / BUSL-1.1) |
| `terraform-ls` | 0.38.3 (nvim の LSP 用) |

## Usage
```sh
direnv allow
terraform init
```

## 規約

- **`nixos-unstable` に変えない。** 安全版が公表・検証されるまで固定のまま。
  外すときは `flake.nix` の `inputs.nixpkgs.url` と `terraformVersion` を一緒に更新する
  (版がズレると評価時に assert で落ちる)。
- provider も固定する。`terraform init` で出る `.terraform.lock.hcl` は **必ずコミット**し、
  `terraform init -upgrade` は安全確認が済むまで使わない。
- `.tfstate` / `*.tfvars` は ignore 済み (`example.tfvars` だけ可)。
- LSP は nvim 側 (`config/lsp.lua` の `terraformls`) が `terraform-ls` を PATH から起動する。
