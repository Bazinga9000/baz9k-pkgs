{
  lib,
  stdenv,
  fetchzip,
  nerd-font-patcher,
  makeNerdFont ? false,
}:

stdenv.mkDerivation rec {
  pname = "kreative-kore-fonts${lib.optionalString makeNerdFont "-nerdfont"}";
  version = "2026-09-21";

  dontUnpack = true;

  nativeBuildInputs = lib.optional makeNerdFont nerd-font-patcher;

  constructium = fetchzip {
    url = "https://github.com/kreativekorp/open-relay/releases/download/${version}/Constructium.zip";
    hash = "sha256-5HUspotwgHylaD0gjaZvzQyb7h2Rbk42eMyd80J1frE=";
    stripRoot = false;
  };

  fairfax = fetchzip {
    url = "https://github.com/kreativekorp/open-relay/releases/download/${version}/Fairfax.zip";
    hash = "sha256-sP/uVBHFfo/s6IiqWYODpN+hchgAHoYXOyWa4pmdit4=";
    stripRoot = false;
  };

  fairfaxHD = fetchzip {
    url = "https://github.com/kreativekorp/open-relay/releases/download/${version}/FairfaxHD.zip";
    hash = "sha256-ryCztwE/tRMMn7PqsmsLZjeWdgbfn6plfh34ATiQ8gM=";
    stripRoot = false;
  };

  kreativeSquare = fetchzip {
    url = "https://github.com/kreativekorp/open-relay/releases/download/${version}/KreativeSquare.zip";
    hash = "sha256-ZuRdRbO4ekSEi1vXMA14DlHgT9eY1V8xQ/veK5C+690=";
    stripRoot = false;
  };

  installPhase = ''
    export FONT_DIR=$out/share/fonts
    mkdir -p $FONT_DIR
    cp $constructium/*.ttf $FONT_DIR
    cp $fairfax/*.ttf $FONT_DIR
    cp $fairfaxHD/*.ttf $FONT_DIR
    cp $kreativeSquare/*.ttf $FONT_DIR
    runHook postInstall
  '';

  postInstall = lib.optionalString makeNerdFont ''
    export HOME=$(mktemp -d)
    TMP_PATCH_DIR=$(mktemp -d)
    echo "Patching fonts with Nerd Font Patcher."
    for font in $out/share/fonts/*.ttf; do
      nerd-font-patcher -c --no-progressbars "$font" --out "$TMP_PATCH_DIR" &
    done
    wait
    rm $out/share/fonts/*.ttf
    mv "$TMP_PATCH_DIR"/*.ttf $out/share/fonts/
  '';

  meta = {
    description = "The most general-purpose and useful fonts produced by Kreative Software.";
    homepage = "https://www.kreativekorp.com/software/fonts/index.shtml";
    license = lib.licenses.ofl;
    maintainers = [ ];
    platforms = lib.platforms.all;
  };
}
