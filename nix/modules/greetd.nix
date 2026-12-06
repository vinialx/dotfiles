{ ... }:

let
  username = "vinicius";
  avatar = ../../assets/pfps/pfp.jpg;
in
{
  programs.dms-greeter = {
    enable = true;

    compositor.name = "hyprland";

    # copies the shell settings, session and wallpaper from this home into
    # the greeter before greetd starts, so the login screen follows the shell.
    configHome = "/home/vinicius";
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/AccountsService/users 0755 root root -"
    "f+ /var/lib/AccountsService/users/${username} 0600 root root - [User]\\nIcon=${avatar}\\n"
  ];
}
