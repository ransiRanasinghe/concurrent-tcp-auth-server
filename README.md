# Concurrent TCP Authentication Server

A secure, high-performance concurrent TCP server written in C, featuring a companion session-aware client utility written in Python 3. This system implements custom application-layer message framing, multi-process architecture handling, and hardened authentication storage.

## Key Architecture & Features

### 1. Networking & Concurrency Architecture
* **Multi-Process Concurrency (`fork`)**: Utilizes an iterative listener process that creates independent system child handling instances via the POSIX `fork()` primitive upon client validation.
* **Zombie Process Mitigation**: Employs non-blocking asynchronous process reaping (`waitpid` with `WNOHANG`) handled dynamically inside a `SIGCHLD` interrupt vector routine.
* **Protocol Framing**: Mitigates TCP byte-stream segment coalescing/fragmentation vulnerabilities by implementing strict Application Layer length-prefixed protocol framing (`LEN:<n>\n<payload>`).

### 2. Built-in Security Matrix
* **Cryptographic Credential Hardening**: Passwords are saved with a dynamically generated 16-character alphanumeric cryptographic salt and processed via an iteration hashing function (`djb2` base block).
* **Automated Brute-Force Rate Protection**: Active session verification locks out targeted users automatically for 300 seconds if 3 sequential authentication mismatches are caught.
* **Inactivity Session Expulsion**: State validation terminates inactive network connections if silent intervals cross a 5-minute hard limit.
* **Network Rate Limiting**: Clamps client interaction channels to a maximum of 20 discrete payload transactions per rolling 60-second window.

### 3. Structural Storage Persistence
* Fully isolated state memory tracking backed by independent data nodes written directly out to `/srv/ie2102/` for zero-loss integrity during structural power or runtime fault restorations.

## Compilation & Deployment

Compile using the automated build configurations via the integrated `Makefile`:

```bash
# Build the target binary executable
make

# Run the backend authentication socket engine
./server_2680

# Spin up an interactive command instance 
python3 client_2680.py
