1. Go to Xero and remove the app from your organisation by going to Settings, Connected Apps.

[[CleanShot 2025-02-27 at 15.25.55@2x.png]]



[[CleanShot 2025-02-27 at 15.26.28@2x.png]]


- Make sure your app is registered at [developer.xero.com](http://developer.xero.com)  with the following configurations: Add the callback redirect URIs. These urs, point to the local machine of Andrew and are used to authenticate with Xero.  Make sure you copy the Client ID and Client Secret (create a new one if needed) here are the Redirect URIs:  http://localhost:8000/callback http://localhost:8001/callback http://localhost:8002/callback http://localhost:8003/callback

- Make sure to create a new Secret Key just for verification. Perhaps even a new client secret 

[[CleanShot 2025-02-27 at 15.29.33@2x.png]]

- Check your “claude_desktop_config.json” at the following path and make sure the values are properly set (make sure the change the <user> to the right Username /Users/<user>/Library/Application\ Support/Claude/claude_desktop_config.json  Set it to the following if not the same. Make sure <user> is set the right value. Also use the right credentials. 


```
{
  "mcpServers": {
    "Xero App": {
      "command": "/Users/<user>/.cargo/bin/uvx",
      "args": [
        "-n",
        "xero-mcp"
      ],
      "env": {
        "XERO_CLIENT_ID": "D14587B1151749F597646C20D11D6A55",
        "XERO_CLIENT_SECRET": "WbfjwJSYoW1IXfVa6fpjwK6iWoAacRU14BS6X1MmA-7VGNh1"
      }
    }
}
 
```


Open Claude and type: 

```
Connect to Xero
```
 You should be seeing  authentications page showing.

Then you can choose the organisation. The account should have sufficient access and not connected to more accounts.


If the authentication is successful then you should be connected and be ready to query. 


IF It fails, I will need to see the log files located at. Can you please make a copy of the folder /Users/<user>/Library/Logs/Claude/ and please share with me.

This allows me to debug it.