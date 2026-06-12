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
    vim.lsp.config('jdtls', {
      root_markers = { 'pom.xml', 'build.gradle', 'build.gradle.kts', 'mvnw', 'gradlew', '.git' }
    })
    vim.lsp.enable('jdtls')
  '';
}
