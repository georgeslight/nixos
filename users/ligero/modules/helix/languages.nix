{ config, pkgs, ... }:

let
  goSnippets = {
    "err" = {
      prefix = "err";
      body = [
        "if err != nil {"
        "\treturn err"
        "}"
      ];
      description = "Error check and return";
    };
    "errf" = {
      prefix = "errf";
      body = [
        "if err != nil {"
        "\treturn fmt.Errorf(\"${"1:context"}: %w\", err)"
        "}"
      ];
      description = "Error check with formatted error wrap";
    };
    "err-check" = {
      prefix = [
        "errcheck"
        "iferr"
      ];
      body = [
        "if err != nil {"
        "\treturn nil, err"
        "}"
      ];
      description = "Error check for functions with return values";
    };
  };

  # Convert the attrset to JSON string
  goSnippetsJSON = builtins.toJSON goSnippets;

in
{

  home.file = {
    ".config/helix/snippets/go.json".text = goSnippetsJSON;
  };

  programs.helix = {
    languages = {
      language-server = {
        hx-lsp = {
          command = "hx-lsp";
        };
        blame-lsp = {
          command = "blame-lsp";
          args = [ "--stdio" ];
        };
        jdtls = {
          command = "jdtls";
          args = [
            "--java-executable"
            "${pkgs.temurin-bin-17}/bin/java"
            "-data"
            "/home/ligero/.cache/jdtls/workspace"
          ];
        };
        # lsp-ai = {
        #   command = "lsp-ai";
        #   args = [ ];
        #   config = {
        #     initializationOptions = {
        #       memory.file_store = { };
        #       models = {
        #         model1 = {
        #           type = "llama_cpp";
        #           repository = "QuantFactory/Meta-Llama-3-70B-Instruct-GGUF-v2";
        #           name = "Meta-Llama-3-70B-Instruct-v2.Q5_K_M.gguf";
        #           n_ctx = 6000;
        #         };
        #       };
        #       chat = [
        #         {
        #           trigger = "!C";
        #           action_display_name = "Chat";
        #           model = "model1";
        #           parameter = {
        #             max_context = 4096;
        #             max_tokens = 1024;
        #             messages = [
        #               {
        #                 role = "system";
        #                 content = "You are a code assistant chatbot. The user will ask you for assistance coding and you will do you best to answer succinctly and accurately";
        #               }
        #             ];
        #           };
        #         }
        #       ];
        #       completion = {
        #         model = "model1";
        #         parameters = {
        #           max_context = 2000;
        #           max_tokens = 32;
        #         };
        #       };
        #     };
        #   };
        # };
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
            tab-width = 2;
            unit = "\t";
          };
          language-servers = [
            "gopls"
            # "lsp-ai"
            "hx-lsp"
            "blame-lsp"
          ];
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
          scope = "source.java";
          injection-regex = "java";
          file-types = [ "java" ];
          grammar = "java";
          roots = [
            "pom.xml"
            "build.gradle"
            ".git"
          ];
          formatter = {
            command = "google-java-format";
            args = [ "-" ];
          };
          indent = {
            tab-width = 4;
            unit = "    ";
          };
          language-servers = [
            "jdtls"
          ];
        }
        {
          name = "yaml";
          formatter = {
            command = "prettierd";
            args = [ ".yaml" ];
          };
        }
        {
          name = "markdown";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "md"
            ];
          };
          auto-format = true;
        }
        {
          name = "javascript";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "js"
            ];
          };
        }
        {
          name = "typescript";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "ts"
            ];
          };
        }
        {
          name = "jsx";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "jsx"
            ];
          };
        }
        {
          name = "tsx";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "tsx"
            ];
          };
        }
        {
          name = "json";
          formatter = {
            command = "deno";
            args = [
              "fmt"
              "-"
              "--ext"
              "json"
            ];
          };
        }
      ];
    };
  };
}
