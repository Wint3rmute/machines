{ pkgs, ... }:
{
  home.packages =
    with pkgs;
    [
      ansible
      clang
      claude-code
      deadnix
      dig
      duf
      entr
      fastfetch
      fd
      ffmpeg
      flyctl
      fzf
      gh
      imagemagick
      jq
      just
      lilypond-unstable
      ncdu
      neovim
      nil
      nixd
      nixfmt
      nixfmt-tree
      nmap
      nodejs
      mediainfo
      pre-commit
      ripgrep
      sd
      sshfs
      statix
      tinymist
      tldr
      tmux
      tree
      typescript-language-server
      typst
      unrar
      uv
      yt-dlp
      zellij
      zoxide
      playwright-mcp
    ]
    # ++ lib.optionals stdenv.hostPlatform.isDarwin [
    #   container
    # ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      bubblewrap
    ];
}
