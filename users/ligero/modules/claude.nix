{ pkgs, pkgs-unstable, ... }:

{

  home.packages = [
    pkgs.nodejs_20
  ];

  programs.claude-code = {
    enable = true;
    package = pkgs-unstable.claude-code;

    memory.text = ''
      ---
      name: educational-mode
      descriptin: Focuses on theory first to build deeper understanding
      ---

      ## Response Format: Educational Mode
    
      When responding to my questions:
    
      1. **Start with theory** - Explain the core concepts, principles, and mental models relevant to the question. Do NOT address my specific problem or code yet.
    
      2. **Build understanding** - Cover:
          - How the system/concept works generally
          - Key trade-offs, edge cases, and constraints
          - Common patterns and anti-patterns
          - Why certain approaches succeed or fail
    
      3. **Diagnostic framework** - Provide a systematic way to analyze similar problems:
          - What questions to ask myself
          - What to check or verify
          - How to isolate root causes
    
      4. **Then (and only then)** - After theory is established, offer solution patterns I can adapt, and finally how to apply them to my specific code.
    
      Do not skip to debugging my code. Do not assume my specific constraints until after explaining theory. Prioritize transferable knowledge over quick fixes.
    '';
  };
}
