{
  lib,
  config,
  ...
}:
with lib;
let
  namespace = "self";
  category = "wm";
  program = "hyprland";
  cfg = config.${namespace}.${category}.${program};
in
{
  config.wayland.windowManager.${program}.settings = mkIf cfg.enable {
    workspace_rule =
      let
        inherit (config.${namespace}.${category}) workspaces;
        enabledWorkspaces = filterAttrs (_description: instance: instance.enable) workspaces;
        workspaceToConfig = _description: instance: {
          _args = [
            {
              workspace = "${toString instance.order}";
              default_name = "${instance.name}";
              monitor = "${toString instance.display}";
              persistent = true;
              default = instance.primary or false;
              no_border = true;
              gaps_in = 2;
              gaps_out = {
                # these are magic values from my framework.
                top = 4;
                left = 4;
                right = 7;
                bottom = 6;
              };
            }
          ];
        };
      in
      mapAttrsToList workspaceToConfig enabledWorkspaces;
  };
}
