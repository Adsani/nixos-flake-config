{ gitName, gitEmail, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = gitName;
        email = gitEmail;
      };
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };
}
