# 💬 Command-Line Chat

A lightweight, multi-user terminal chat application written in C using TCP sockets and POSIX threads.

---

## One-Command Install

Anyone on your network can install the app with a single command:

```sh
curl -fsS "https://mydomain.com/command-line-chat/install.sh" | sh
```

This will download the source, compile it, and install `chat_server` and `chat_client` into `~/.local/bin`.

> **Note:** `gcc`, `make`, and `curl` must be installed on the target machine.

---

## Usage

### 1. Start the server (you only need one)
```sh
chat_server
```

### 2. Each user joins the chat
```sh
chat_client <server-ip>
```
Replace `<server-ip>` with your machine's LAN IP address (e.g. `192.168.1.10`).  
If running locally: `chat_client 127.0.0.1`

### 3. Chat!
- Type a message and press **Enter** to send.
- Everyone sees each other's messages prefixed with their name.
- Type `exit` or press **Ctrl+C** to leave.

---

## Hosting the Installer (for the teacher / admin)

To host the install script and source files at `https://mydomain.com/command-line-chat/`, your web server just needs to serve these files:

| File | Description |
|---|---|
| `install.sh`     | The installer script |
| `chat_server.c`  | Server source code |
| `chat_client.c`  | Client source code |
| `Makefile`       | Build file |

### Example with Python (quick local hosting)
```sh
# In the project directory:
python3 -m http.server 8080
```
Then share your IP: `curl -fsS "http://<your-ip>:8080/install.sh" | sh`

### Example with Nginx
Put the files in your web root and serve them statically:
```nginx
location /command-line-chat/ {
    root /var/www/html;
    autoindex off;
}
```

---

## Building Manually

```sh
make          # builds chat_server and chat_client
make clean    # removes compiled binaries
```

---

## How It Works

| Component | Details |
|---|---|
| Protocol | TCP over IPv4 |
| Port | 4444 |
| Concurrency | One `pthread` per client on the server; two threads on the client (send + receive) |
| Max clients | 100 |
