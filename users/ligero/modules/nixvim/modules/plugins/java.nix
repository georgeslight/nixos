{ pkgs, ... }:
{
  programs.nixvim.extraPlugins = with pkgs.vimPlugins; [
    nvim-java
    nui-nvim
    nvim-dap
    spring-boot-nvim
  ];

  programs.nixvim.extraConfigLua = ''
    require('java').setup({
      jdk = {
        auto_install = true,
        version = '17',
      },
    })
    vim.lsp.enable('jdtls')
  '';
}
