MK3 Amiga - UDP debug log receiver (Windows PC)

1. On the Amiga, in Konfig, Debug tab: tick "UDP log", set "UDP host" to this PC's IP address and "UDP port" to 5514.
   The Amiga needs a running TCP/IP stack (bsdsocket.library).
2. On the PC, double-click Receive-MK3Log.bat before starting the game.
   If Windows asks, allow it through the firewall for UDP port 5514 on your home network.
3. Start the game. Every log line shows in the window and is saved to PC\logs\mk3-udp-<date>-<time>.log.
4. Close the window or press Ctrl+C to stop. Untick "UDP log" again for normal play.
