# User configuration
- Stylix
- Plasma manager
- Home manager
- NH needs environment variables for conveniance

# Global configuration
- Copy my arch zsh dotfiles across
  * I modified the /etc/ files as well

- Move the user configured programs from the system config to the home config:
  * I want to keep the system side of the config as trimmed down and slim as I can get it

- Stylix:
  * Applied at the system level and seems to be inheritable by the user level?

- NAS mounts:
  * These are samba shares mounted in my home directory on my current system, but it won't do for NixOS
- Samba
  * Resharing the same shares to my tailscale for conveniance
  * Permissions need to be watched

- FTP
  * Infrequent use, but nice to have
  * Something in ``/srv/ftp`` is what I currently use

- Docker services to setup under NixOS:
  * arr
  * QBT
  * Jellyfin
  * Immich
  * Nginx (reverse proxy)

- lm_sensors:
  * Can only be done on the workstation

- NetworkManager:
  * Creates two users by default that aren't needed:
    (nm-iodine and nm-openvpn)
    Fixing this would involve changing the nixpkg? Feasible for autistic needs?

- WPA supplicant:
  * The systemd services seems to run constantly
  * Under my Arch system: the service starts only on connection to wifi
  * Is there a solution? Am I just that autistic?

- Tailscale:
  * I don't belive the trustedInterface line is required for tailscale in network.nix:22:
    ``networking.firewall.trustedInterfaces = [config.services.tailscale.interfaceName]``
    I have verified that nftables will be managed on the fly by tailscale to do this automatically
    See: https://tailscale.com/docs/reference/netfilter-modes

- OBS Studio:
  * Verify that AV1 and GPU accelerated encoding is possible on the final system

  * (Might be fixed as of https://github.com/FiniteSingularity/obs-stroke-glow-shadow/commit/19e45e535efc85a69f764158aefc7ac7da88ba4d)
  * [ 80%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
           /build/source/src/obs-utils.c: In function 'load_shader_from_file':
           /build/source/src/obs-utils.c:117:37: error: initialization discards 'const' qualifier from pointer target type [-Werror=discarded-qualifiers]
            char *pos = strrchr(file_name, '/');
          cc1: all warnings being treated as errors