{ pkgs, ... }:
let
  containerDir = builtins.readDir ./.;
  scripts = pkgs.lib.filterAttrs (
    name: type: type == "regular" && pkgs.lib.hasSuffix ".sh" name
  ) containerDir;
  packagesScripts = map (
    name: pkgs.writeShellScriptBin (pkgs.lib.removeSuffix ".sh" name) (builtins.readFile ./${name})
  ) (builtins.attrNames scripts);

  myScripts = pkgs.symlinkJoin {
    name = "my-scripts";
    paths = packagesScripts;
  };
in
{
  home.packages = [ myScripts ];
}
