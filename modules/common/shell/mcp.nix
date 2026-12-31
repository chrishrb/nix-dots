{ config, pkgs, ... }:
{
  home-manager.users.${config.user}.programs.mcp = {
    enable = true;

    # MCP servers used in all ai tools like nvim, claude-code, ..
    servers = {
      context7 = {
        # Local stdio server (https://context7.com/docs/resources/all-clients).
        # The remote HTTP variant would need the key inlined in a header, which
        # home-manager can't read from a file; env `.file` refs get wrapped.
        command = "${pkgs.context7-mcp}/bin/context7-mcp";
        env = {
          CONTEXT7_API_KEY.file = "${config.home-manager.users.${config.user}.age.secrets.context7.path}";
        };
        transportType = "stdio";
      };
      chrome-devtools = {
        command = "${pkgs.chrome-devtools-mcp}/bin/chrome-devtools-mcp";
      };
      grafana = {
        command = "${pkgs.mcp-grafana}/bin/mcp-grafana";
        args = [
          "-t"
          "stdio"
        ];
        env = {
          GRAFANA_URL = "https://grafana.infrastructure.gipedo.io";
          GRAFANA_SERVICE_ACCOUNT_TOKEN.file = "${config.home-manager.users.${config.user}.age.secrets.grafana.path
          }";
          GRAFANA_ORG_ID = "1";
        };
        transportType = "stdio";
      };
      playwright = {
        command = "${pkgs.playwright-mcp}/bin/playwright-mcp";
      };
    };
  };
}
