{
  stdenvNoCC,
  iosevka,
  nerd-font-patcher,
}: let
  weight = n: {
    shape = n;
    menu = n;
    css = n;
  };

  base = iosevka.override {
    set = "Chimera";
    privateBuildPlan = {
      family = "Iosevka Chimera";
      spacing = "normal";
      serifs = "sans";
      noCvSs = true;
      exportGlyphNames = true;

      variants.inherits = "ss14";
      ligations.inherits = "purescript";

      weights = {
        Regular = weight 400;
        Bold = weight 700;
      };
      slopes = {
        Upright = {
          angle = 0;
          shape = "upright";
          menu = "upright";
          css = "normal";
        };
        Italic = {
          angle = 9.4;
          shape = "italic";
          menu = "italic";
          css = "italic";
        };
      };
    };
  };
in
  stdenvNoCC.mkDerivation {
    pname = "iosevka-chimera-nerd-font";
    inherit (base) version;

    dontUnpack = true;
    dontBuild = true;
    nativeBuildInputs = [nerd-font-patcher];

    installPhase = ''
      runHook preInstall

      export HOME=$TMPDIR
      out_dir="$out/share/fonts/truetype"
      mkdir -p "$out_dir"

      for f in ${base}/share/fonts/truetype/*.ttf; do
        nerd-font-patcher --quiet --complete --mono --outputdir "$out_dir" "$f"
      done

      runHook postInstall
    '';

    meta =
      base.meta
      // {
        description = "Custom Iosevka build patched with Nerd Font glyphs";
      };
  }
