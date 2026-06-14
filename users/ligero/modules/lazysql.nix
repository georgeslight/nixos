{ pkgs, ... }:

{
  programs.lazysql = {
    enable = true;
    package = pkgs.lazysql;
    # settings = ''
    #   [application]
    #   DefaultPageSize = 500

    #   [[database]]
    #   Name = 'duckDB'
    #   Provider = 'duckdb'
    #   URL = 'postgres://localhost/myproject_dev'    };
    # '';
  };
}
