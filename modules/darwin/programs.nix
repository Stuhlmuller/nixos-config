{ lib, ... }:
let
  skillsDirectory = ../../.agents/skills;
  skills = lib.filterAttrs (
    name: type: type == "directory" && builtins.pathExists (skillsDirectory + "/${name}/SKILL.md")
  ) (builtins.readDir skillsDirectory);
in
{
  programs.direnv.enable = true;

  environment.etc = lib.mapAttrs' (name: _: {
    name = "codex/skills/${name}";
    value.source = skillsDirectory + "/${name}";
  }) skills;
}
