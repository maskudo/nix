{
  username,
  lib,
  config,
  ...
}:
{

  services.mpd = lib.mkIf config.my.gui.enable {
    enable = true;
    musicDirectory = "/home/${username}/Music";
    extraConfig = ''
      audio_output {
        type "pulse"
        name "PipeWire via PulseAudio"
        mixer_type "software"
      }
    '';
  };
}
