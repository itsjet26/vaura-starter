# VAURA starter

The starting folder for the Claude Code cloud chats that make VAURA ads with Grok Bot. Nothing of the workflow is here:
the kit (rules, workflow, tools) is served by VAURA to each workspace with its own key and downloaded into `kit/` when a
chat starts (`get_kit.sh`, run by the start hook and the cloud environment's setup).

To use it: make your workspace's "Cloud editor (VAURA)" environment at claude.ai/code, then put its id in VAURA
Settings → Grok Bot → Cloud ad chats. Grok Bot and the ad chats take it from there.

An ad's main chat asks VAURA for its scene chats, and your Grok bot opens them, so Claude never stops to ask about opening a chat.
Every price still waits for your yes on VAURA's card.
