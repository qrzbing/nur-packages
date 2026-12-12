# nur-packages

**My personal [NUR](https://github.com/nix-community/NUR) repository**

[![Cachix Cache](https://img.shields.io/badge/cachix-honkai-blue.svg)](https://honkai.cachix.org)

## Package Categories

- **`qrzAi.*`** ([`pkgs/qrz-ai/`](./pkgs/qrz-ai/)): AI skills, MCP servers, and agent tooling (e.g. `qrzAi.ponytail-skills`, `qrzAi.vmware-mcp`, `qrzAi.burpsuite-mcp-proxy`, `qrzAi.ida-no-mcp`).
- **`qrzCustomized.*`** ([`pkgs/qrz-customized/`](./pkgs/qrz-customized/)): Personal customized versions of packages that already exist in `nixpkgs` (e.g. `qrzCustomized.musescore`, `qrzCustomized.paseo`). Kept under a dedicated namespace to avoid overlay collisions with upstream `nixpkgs`; no backward-compatibility guarantees.
- **Top-level packages** ([`pkgs/uncategorized/`](./pkgs/uncategorized/)): Standalone packages not in `nixpkgs`, exposed flat at the top level (e.g. `audiveris`, `lanxin`, `opentrace`, `quartz`, `qylock`, `sam-toki-mouse-cursors`, `star-rail-grub-theme-firefly-cn`, `tiny-dlna`, `winc`).

> [!NOTE]
> `lanxin` is unfree and still depends on `gtk2` (marked broken in `nixpkgs-unstable`). To evaluate/build it via NUR or a custom `nixpkgs`, enable `allowUnfree = true` and configure `problems.handlers."gtk+".broken = "ignore"` (or `"warn"`).

## Binary Cache

Selected packages (see [cachix.toml](./cachix.toml)) are built and pushed to [honkai.cachix.org](https://honkai.cachix.org).

Using `cachix` CLI:

```bash
cachix use honkai
```

Or in your NixOS / Nix configuration:

```nix
nix.settings = {
  extra-substituters = [ "https://honkai.cachix.org" ];
  extra-trusted-public-keys = [
    "honkai.cachix.org-1:pl519y6s+PfkAR9Iqwsy5o5e+wjE2AZZrG9qB0SMrm8="
  ];
};
```
