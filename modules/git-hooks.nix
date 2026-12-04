{ inputs, ... }:
{
  imports = [ inputs.git-hooks.flakeModule ];

  perSystem = {
    pre-commit.settings.hooks = {
      commitizen.enable = true;
      gitleaks.enable = true;
      treefmt.enable = true;
    };
  };
}
