{ lib, ... }:

let
  browser = "google-chrome.desktop";
  video = "mpv.desktop";
  image = "org.gnome.Loupe.desktop";
  audio = "org.gnome.Rhythmbox3.desktop";
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;
      "x-scheme-handler/about" = browser;
      "x-scheme-handler/unknown" = browser;
    }
    // lib.genAttrs [
      "video/mp4"
      "video/x-matroska"
      "video/webm"
      "video/quicktime"
      "video/x-msvideo"
      "video/mpeg"
      "video/mp2t"
      "video/x-flv"
      "video/x-ms-wmv"
      "video/3gpp"
      "video/ogg"
    ] (_: video)
    // lib.genAttrs [
      "image/jpeg"
      "image/png"
      "image/gif"
      "image/webp"
      "image/tiff"
      "image/bmp"
      "image/svg+xml"
      "image/heif"
      "image/heic"
      "image/avif"
      "image/jxl"
    ] (_: image)
    // lib.genAttrs [
      "audio/mpeg"
      "audio/flac"
      "audio/mp4"
      "audio/aac"
      "audio/ogg"
      "audio/x-vorbis+ogg"
      "audio/x-opus+ogg"
      "audio/x-wav"
    ] (_: audio);
  };
}
