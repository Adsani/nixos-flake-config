{ ... }:

{
  time.timeZone = "Asia/Jakarta";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_TIME = "id_ID.UTF-8";
    LC_MONETARY = "id_ID.UTF-8";
    LC_PAPER = "id_ID.UTF-8";
    LC_MEASUREMENT = "id_ID.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
}
