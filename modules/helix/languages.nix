{ config, pkgs, ... }:

{
  programs.helix = {
    languages = {
      language-server = {
        lsp-ai = {
          command = "lsp-ai";
          args = [ ];
          config = {
            initializationOptions = {
              memory.file_store = { };
              models = {
                model1 = {
                  type = "llama_cpp";
                  repository = "QuantFactory/Meta-Llama-3-70B-Instruct-GGUF-v2";
                  name = "Meta-Llama-3-70B-Instruct-v2.Q5_K_M.gguf";
                  n_ctx = 6000;
                };
              };
              chat = [
                {
                  trigger = "!C";
                  action_display_name = "Chat";
                  model = "model1";
                  parameter = {
                    max_context = 4096;
                    max_tokens = 1024;
                    messages = [
                      {
                        role = "system";
                        content = "You are a code assistant chatbot. The user will ask you for assistance coding and you will do you best to answer succinctly and accurately";
                      }
                    ];
                  };
                }
              ];
              completion = {
                model = "model1";
                parameters = {
                  max_context = 2000;
                  max_tokens = 32;
                };
              };
            };
          };
        };
      };
      # Go
      language = [
        {
          name = "go";
          language-id = "go";
          scope = "source.go";
          injection-regex = "go";
          file-types = [ "go" ];
          roots = [
            "go.work"
            "go.mod"
          ];
          auto-format = true;
          comment-token = "//";
          block-comment-tokens = {
            start = "/*";
            end = "*/";
          };
          indent = {
            tab-width = 4;
            unit = "\t";
          };
          language-servers = [ "gopls" "lsp-ai" ];
          formatter.command = "goimports"; # The LSP formatter (gofmt) does not fix imports, goimports should be used instead
        }
        {
          name = "sql";
          formatter = {
            command = "sqlformat";
            args = [
              "--reindent"
              "--indent_width"
              "2"
              "--keywords"
              "upper"
              "--identifiers"
              "lower"
              "-"
            ];
          };
        }
        {
          name = "java";
          formatter = {
            command = "google-java-format";
            args = [ "-" ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
        }
        {
          name = "yaml";
          formatter = {
            command = "prettierd";
            args = [ ".yaml" ];
          };
        }
      ];
    };
  };
}
