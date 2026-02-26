Claude Desktop
https://claude.ai/download

Astral UV/uvx

https://docs.astral.sh/uv/getting-started/installation/

Get your Home folder in terminal: 

$ echo $HOME
/User/nasir


Open the MCP config file from the Claude Developer preferences

[[CleanShot 2025-01-23 at 16.50.14@2x.png]]

MCP Config

{
  "mcpServers": {
      "Xero App": {
          "command": "/Users/nasir/.cargo/bin/uvx",
          "args": \[
              "xero-mcp"
          \],
          "env": {
              "XERO_CLIENT_ID": "D14587B1151749F597646C20D11D6A55",
              "XERO_CLIENT_SECRET": "WbfjwJSYoW1IXfVa6fpjwK6iWoAacRU14BS6X1MmA-7VGNh1"
          }
      }
  }
}