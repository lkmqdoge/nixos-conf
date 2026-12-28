{
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      let
        firefox = "firefox.desktop";
        imageViewer = "org.gnome.Loupe.desktop";
        videoPlayer = "vlc.desktop";
      in {
        "text/html" = firefox;
        "x-scheme-handler/http" = firefox;
        "x-scheme-handler/https" = firefox;
        "x-scheme-handler/about" = firefox;
        "x-scheme-handler/unknown" = firefox;

        "inode/directory" = "thunar.desktop";
        "image/jpeg" = imageViewer;
        "image/png" = imageViewer;
        "image/gif" = imageViewer;
        "image/webp" = imageViewer;
        "image/avif" = imageViewer;
        "image/bmp" = imageViewer;
        "image/tiff" = imageViewer;
        "image/svg+xml" = imageViewer;

        "video/mp4" = videoPlayer;
        "video/webm" = videoPlayer;
        "video/avi" = videoPlayer;

        "audio/flac" = videoPlayer;
        "audio/mp3" = videoPlayer;
        "audio/opus" = videoPlayer;
        "audio/mp4a" = videoPlayer;
        "audio/m3u" = videoPlayer;
      };
  };
}
