{ username, constants, ... }: {
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      PermitEmptyPasswords = false;
      KbdInteractiveAuthentication = false;
      # Only the admin account and the forgejo git shell may log in.
      AllowUsers = [
        username
        "git"
      ];
    };
  };

  users.users.${constants.username}.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEipW5hCYEtbEbDlVziWpkRwb09JvtzkB6gnjOB2FYzL"
  ];

}
