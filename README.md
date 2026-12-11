# nur-packages

**My personal [NUR](https://github.com/nix-community/NUR) repository**

[![Cachix Cache](https://img.shields.io/badge/cachix-honkai-blue.svg)](https://honkai.cachix.org)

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
