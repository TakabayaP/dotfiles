{ pkgs, ... }:
{
  xdg.configFile."sketchybar" = {
    source = pkgs.runCommandCC "sketchybar-config" { } ''
      cp -R ${./sketchybar} "$out"
      chmod u+w "$out/plugins"
      $CC -Os -framework Carbon -framework Foundation \
        ${./sketchybar-input-source.m} -o "$out/plugins/input-source"
    '';
    recursive = true;
  };
}
