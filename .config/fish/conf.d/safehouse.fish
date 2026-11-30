# LLM-generated from: https://aistudio.google.com/prompts/19ijMvBBuawn151643o7osAcoz7KTK4IK
set -gx SAFEHOUSE_APPEND_PROFILE "$HOME/.config/agent-safehouse/local-overrides.sb"

function safe --description "Run a command inside Agent Safehouse"
    safehouse --append-profile="$SAFEHOUSE_APPEND_PROFILE" $argv
end

function safekeys --description "Run inside Safehouse, passing only LLM API keys"
    # Only list the provider keys you actually use; all other env secrets stay stripped
    safe --env-pass=ANTHROPIC_API_KEY,OPENAI_API_KEY,GEMINI_API_KEY,OPENROUTER_API_KEY $argv
end

function opencode --description "Run OpenCode 2.x inside Safehouse (standalone + auto-approve)"
    # --standalone: keeps OpenCode 2's server inside the sandbox (prevents attaching to an unsandboxed daemon)
    # --auto: enables OpenCode 2's TUI auto-approve mode (honors explicit deny rules in opencode.json)
    safekeys opencode --standalone --auto $argv
end
