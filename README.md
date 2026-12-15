# astigmo

> My blog post:
>
> - [Evolving a Coding Font for Astigmatism](https://healeycodes.com/evolving-a-coding-font-for-astigmatism)

---

🔤 A coding font evolved for Astigmatism.


![Astigmo title surrounded by letters from the font](promo.png)

## Install with Nix

The repo includes a Nix flake. Add it as an input:

```nix
inputs.astigmo.url = "github:healeycodes/astigmo";
```

Then add the package to `fonts.packages` (NixOS) or `home.packages` (Home Manager):

```nix
inputs.astigmo.packages.${pkgs.stdenv.hostPlatform.system}.default
```
