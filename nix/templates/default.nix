{
  node = {
    path = ./node;
    description = "Node LTS";
  };
  rust = {
    path = ./rust;
    description = "rust";
  };
  csharp = {
    path = ./csharp;
    description = "C# (dotnet SDK + roslyn-ls)";
  };
  dotnet = {
    path = ./dotnet;
    description = "dotnet (C# + VB.NET)";
  };
  typst = {
    path = ./typst;
    description = "typst";
  };
  go = {
    path = ./go;
    description = "go";
  };
  c = {
    path = ./c;
    description = "c";
  };
  cpp = {
    path = ./cpp;
    description = "c++";
  };
  bun = {
    path = ./bun;
    description = "Bun";
  };
  python = {
    path = ./python;
    description = "Python (uv + basedpyright + ruff)";
  };
  security = {
    path = ./security;
    description = "Security scan (nmap + nuclei + testssl + zap)";
  };
  terraform = {
    path = ./terraform;
    description = "Terraform (pinned pre-HCSEC-2026-64) + terraform-ls";
  };
}
