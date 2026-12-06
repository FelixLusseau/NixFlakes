{
  lib,
  fetchurl,
  appimageTools,
}:

let
  pname = "freelens";
  version = "2.1.0";

  src = fetchurl {
    url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";
    sha256 = "sha256-D3xaJA7e5mTSXxwYKDp6Z62Y3PM/TQPMMZv1gb/tG9I=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };

in
appimageTools.wrapType2 {
  inherit pname version src;
  unshareIpc = false;

  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/freelens.desktop $out/share/applications/${pname}.desktop
    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/freelens.png \
       $out/share/icons/hicolor/512x512/apps/${pname}.png

    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Icon=freelens' 'Icon=${pname}' \
      --replace 'Exec=AppRun' 'Exec=${pname}'
  '';

  meta = {
    description = "The Kubernetes IDE";
    homepage = "https://github.com/freelensapp/freelens";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      FelixLusseau
    ];
    mainProgram = "freelens";
    platforms = [ "x86_64-linux" ];
  };
}
