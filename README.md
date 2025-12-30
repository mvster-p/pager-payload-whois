# pager-payload-whois

A Pineapple Pager payload that performs a WHOIS lookup on a user-provided IP address or domain and displays the results directly in the Pager log.

Designed for quick reconnaissance and OSINT-style lookups from the Pager interface.

---

## Features

- Interactive IP / domain prompt using `IP_PICKER`
- Displays full WHOIS output line-by-line in the Pager log
- Graceful handling of cancel, reject, and error states
- Lightweight and fast

---

## Requirements

- Pineapple Pager device
- Firmware with:
  - Duckyscript support
  - `whois` installed (default on most builds)
- **Active internet connection**  
  WHOIS lookups require external network access and will fail if the device is offline.

---

## Installation

1. Clone or download this repository:
   git clone https://github.com/mvster-p/pager-payload-whois.git

2. Copy the payload to the Pager payload directory:
   cp whois.sh /root/payloads/

3. Make the script executable:
   chmod +x /root/payloads/whois.sh

4. Run the payload from the Pager UI.
