# NETRO — Server Billboard

A blue animated **NETRO** label above each player's character.

## Everyone-visible setup

1. Open your Roblox experience in Roblox Studio.
2. In Explorer, open **ServerScriptService**.
3. Insert a normal **Script** (not a LocalScript).
4. Copy all of `NETRO_Server.lua` into that Script.
5. Test with two players in Studio.

The server creates the BillboardGui and its animated blue gradient. Since the GUI is created by the server and parented to each character, it replicates to all players.

## Local preview

`NETRO_Client.lua` is optional. Put it in **StarterPlayer > StarterPlayerScripts** as a LocalScript. It only previews the effect on your own client.

## Important

A GitHub repository stores source code; it does not grant permissions in another Roblox experience. A client executor cannot turn a local GUI into a server-replicated GUI. The experience owner or an authorized developer must install the server script in ServerScriptService.

No executor, backdoor, or permission bypass is included.
