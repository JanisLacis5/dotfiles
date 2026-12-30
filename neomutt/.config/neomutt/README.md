# NeoMutt starter config

## Daily use on this machine

NeoMutt and both sync jobs use the Gmail app password in the login keyring.
While it is locked, they use a separate in-memory GNOME session keyring.
NeoMutt prompts for KeePass if the selected keyring has no entry. The session
entry disappears when the keyring daemon exits.

After rotating the app password in KeePass, run
`~/.config/neomutt/netdev-auth unlock` to update the selected entry. If the
login keyring was locked, repeat this after unlocking it to update its copy.

Unlock and **F6** in the message list or pager start both background jobs.
Korgalore imports from lore into Gmail every five minutes. NeoMutt's local
mailbox syncs from Gmail every two minutes. During a backlog, newly imported
mail appears on subsequent syncs. Check the import with
`journalctl --user -u korgalore.service`.

After the first successful sync, `neomutt` opens `~/Mail/netdev`. Check the
last sync with `systemctl --user status neomutt-netdev.service` and the next
run with `systemctl --user list-timers neomutt-netdev.timer`. If mail stops
arriving, check the journal with `journalctl --user -u neomutt-netdev.service`.

The sidebar opens Primary, Sent Mail, Drafts, Spam, and Bin on demand. Their
live entries and counts become available when you connect. Primary uses Gmail's
category filter. To work directly with Gmail labels on a list message, open
`=netdev` with `c`. The local copy supports normal flags and threaded replies.
Confirmed deletes copy to Gmail Bin and require connectivity. `u` reverses a
pending deletion before a mailbox sync. Keep the hidden mbsync state files
with the Maildir whenever you move or back it up.

Press **F8** for an indexed, read-only netdev search. For example,
`subject:patch AND netif_receive_skb` searches patch subjects and message
text. The index refreshes after each successful sync. The existing `L` limit
and `/` search still use NeoMutt patterns in the current mailbox.

This config mirrors the uploaded Neovim setup where that makes sense:

- Catppuccin Mocha colours
- `j/k`, `gg/G`, Ctrl-d/Ctrl-u movement
- Space-leader macros
- Ctrl-h/Ctrl-l and Tab/Shift-Tab mailbox navigation
- NeoVim as the message editor
- Sidebar as the rough equivalent of NvimTree

## Install

```sh
mkdir -p ~/.config/neomutt ~/.cache/neomutt/{headers,bodies}
cp neomuttrc colors-catppuccin-mocha bindings-vim mailcap ~/.config/neomutt/
cp account.example ~/.config/neomutt/account
chmod 600 ~/.config/neomutt/account
$EDITOR ~/.config/neomutt/account
```

Then uncomment this line in `~/.config/neomutt/neomuttrc`:

```neomuttrc
source ~/.config/neomutt/account
```

Start with:

```sh
neomutt
```

Check configuration errors with:

```sh
neomutt -F ~/.config/neomutt/neomuttrc -Q sort -Q header_cache
```

## Required / optional tools

- Required: NeoMutt, NeoVim
- Recommended: `pass` or `secret-tool` for credentials
- HTML rendering: `w3m` or `lynx`
- GUI attachment opening: `xdg-open`

## Important

The account file is not plug-and-play. IMAP hosts, SMTP hosts, ports, folder names,
and authentication differ by provider. Blindly pasting credentials into the main
config is bad practice; keep `account` mode `0600` and preferably use a password manager.

Some terminals do not transmit every modified key distinctly. If Ctrl-h or Shift-Tab
behaves strangely, inspect the terminal/tmux bindings before blaming NeoMutt.
