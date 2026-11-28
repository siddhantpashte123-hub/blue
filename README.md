# 🔵 blue — VPS ka jhatpat toolkit

Ek hi command se poora VPS manage karo. `blue` ek chhota (single-file) bash CLI hai jo
naye VPS pe boring setup kaam — update, install, monitoring, firewall, docker, speedtest,
one-click app installers — sab `blue <something>` me convert kar deta hai.

Aur apna **`bluefetch`** — neofetch se behtar system panel, bina kuch install kiye. 💙

```bash
bluefetch        # premium system panel (blue ka apna fetch)
blue update      # apt update + upgrade
blue doctor      # server health check
```

---

## ⚡ 1-Click Install

```bash
curl -fsSL https://raw.githubusercontent.com/siddhantpashte123-hub/blue/main/install.sh | sudo bash
```

`blue` aur `bluefetch` dono install ho jaate hain (`/usr/local/bin/`).

<details>
<summary><b>Git clone se install (offline / bina curl pipe)</b></summary>

```bash
git clone https://github.com/siddhantpashte123-hub/blue.git
cd blue
sudo bash install.sh
```
</details>

<details>
<summary><b>Uninstall</b></summary>

```bash
curl -fsSL https://raw.githubusercontent.com/siddhantpashte123-hub/blue/main/install.sh | sudo bash -s -- --uninstall
```
</details>

<details>
<summary><b>Update blue khud ko</b></summary>

```bash
sudo blue self-update
```
</details>

---

## ✨ bluefetch

`neofetch` ka modern, fast replacement — blue ke andar hi built-in. Kuch install nahi,
koi dependency nahi, bas chalao:

```
  ██████╗ ██╗     ██╗   ██╗███████╗      user@vps
  ██╔══██╗██║     ██║   ██║██╔════╝      ─────────────
  ██████╔╝██║     ██║   ██║█████╗        OS         Debian GNU/Linux 12 x86_64
  ██╔══██╗██║     ██║   ██║██╔══╝        Kernel     6.1.0-18-amd64
  ██████╔╝███████╗╚██████╔╝███████╗      Uptime     3h 12m · load 0.08
  ╚═════╝ ╚══════╝ ╚═════╝ ╚══════╝      Shell      bash
      b l u e f e t c h   ·   v2.0.0     Terminal   xterm-256color (ssh)
                                         Packages   412 dpkg
                                         CPU        Intel Xeon @ 2.60GHz (4 cores)
                                         Memory     ████░░░░░░░░ 1.4 GiB / 7.8 GiB  18%
                                         Swap       █░░░░░░░░░░░ 64 MiB / 2.0 GiB  3%
                                         Disk /     ██░░░░░░░░░░ 8.1 GiB / 40 GiB  20%
                                         Network    eth0 · 10.0.0.5
                                         Docker     2 running

                                         ██ ██ ██ ██ ██ ██ ██ ██  (color palette)
                                         blue v2.0.0
```

| Flag | Kya karta hai |
|---|---|
| `bluefetch` | full panel (logo + info) |
| `bluefetch --net` | public IP bhi dikhao |
| `bluefetch --no-logo` | sirf info |
| `bluefetch --compact` | ek column, compact |

Aliases:: `blue fetch`, `blue info`, `bluefetch`

**Kyun better hai neofetch se?**

- 100% bash — install karne ke liye kuch nahi chahiye, `git`/`python` ki zaroorat nahi
- Colored usage bars (RAM / swap / disk) — ek nazar me pata chal jaata hai kya full ho raha hai
- Docker containers, terminal, SSH flag — server ke liye zaroori cheezein built-in
- Har distro pe chalta hai (Debian/Ubuntu/Fedora/Arch/Alpine)
- Blue ka gradient logo, aur `--no-color` / non-TTY pe saaf plain text

---

## 📦 One-shot App Installers

```bash
blue apps                    # available apps
sudo blue install bluekvm    # bluekvm (KVM / VPS panel)
sudo blue install vpsmanager # vpsmanager (VPS deploy manager)
```

| App | Kya install hota hai | Source |
|---|---|---|
| `bluekvm` | KVM / VPS panel installer | `siddhantpashte123-hub/BKUEKVM-` |
| `vpsmanager` | VPS deploy manager (noir installer) | `siddhantpashte123-hub/vps-deploy-ment` |

Andar kya hota hai: installer download → sandbox check → `bash` se run. Fail hone pe poora
log dikhta hai, chup-chaap fail nahi hota.

```bash
# andar-andar yahi chalta hai:
# bluekvm   : curl https://raw.githubusercontent.com/siddhantpashte123-hub/BKUEKVM-/main/installer/install.sh | bash
# vpsmanager: curl .../vps-deploy-ment/main/install.sh -o /tmp/noir-install.sh && sudo bash /tmp/noir-install.sh
```

---

## 📋 Commands

### CORE
| Command | Kya karta hai |
|---|---|
| `blue update` | package list refresh + upgrade (`apt update` + `apt upgrade`) |
| `blue upgrade` | full / dist-upgrade |
| `blue install <pkg...>` | package **ya app** install (`blue install nginx git`, `blue install bluekvm`) |
| `blue remove <pkg...>` | package remove |
| `blue search <term>` | package search |
| `blue neofetch` | neofetch install karke chalao |
| `blue fetch` | bluefetch — built-in premium panel |

### 🖥️ SYSTEM
| Command | Kya karta hai |
|---|---|
| `blue doctor` | health check — disk, RAM, swap, services, firewall, updates, NTP |
| `blue cpu` | load + top CPU processes |
| `blue mem` | RAM usage + top RAM users |
| `blue disk` | disk usage + bade folders |
| `blue ports` | khule hue ports (`ss -tulpn`) |
| `blue services` | failed systemd services |
| `blue logs [service]` | journal logs (`blue logs nginx`) |
| `blue top` | htop (auto install) |
| `blue clean` | cache + purane logs + docker junk clean |
| `blue swap 2G` | swapfile banao |
| `blue time Asia/Kolkata` | timezone set |
| `blue hostname myvps` | hostname change |
| `blue user add rahul` | sudo user banao |
| `blue user del rahul` | user hatao |
| `blue backup /etc` | tar.gz backup (`/root/blue-backups/`) |
| `blue reboot` | safe reboot |

### 🌐 NETWORK
| Command | Kya karta hai |
|---|---|
| `blue ip` | private + public IP, gateway |
| `blue speedtest` | Ookla speedtest |
| `blue bench` | disk read/write + network benchmark |
| `blue ping google.com` | ping test |
| `blue portcheck 1.2.3.4 80` | remote port check |
| `blue dns example.com` | A / AAAA / MX / NS / TXT |
| `blue trace google.com` | traceroute |
| `blue bbr` | BBR + fq tuning (speed boost) |

### 🔒 SECURITY
| Command | Kya karta hai |
|---|---|
| `blue firewall status|on|off` | ufw control |
| `blue firewall allow 8080` | port allow |
| `blue firewall deny 3306` | port block |
| `blue ssh` | SSH info |
| `blue ssh harden` | key-only login |
| `blue ssh port 2222` | SSH port change |
| `blue fail2ban` | brute-force protection |

### 📦 STACKS
| Command | Kya karta hai |
|---|---|
| `blue docker` | Docker + compose plugin |
| `blue node` | Node.js LTS (default 22, `blue node 20`) |
| `blue python` | python3 + pip + venv |
| `blue nginx` | nginx install + enable |
| `blue tools` | git, curl, htop, nano, jq, tmux, neofetch... |

### ⚙️ MISC
| Command | Kya karta hai |
|---|---|
| `blue` / `blue menu` | interactive menu (dashboard ke saath) |
| `blue apps` | app installers ki list |
| `blue self-update` | latest blue |
| `blue version` / `blue help` | version / help |

**Flags:** `-y` / `--yes`, `--no-color`, `-h`, `-v`

---

## 🧠 Design notes

- **Distro-agnostic:** `apt`, `dnf`, `yum`, `pacman`, `apk`, `zypper`.
- **Premium feel:** gradient logo, spinners, colored bars, `✓ / ✗ / ▸` states, timing (`(7s)`).
- **Safety first:** har destructive kaam se pehle confirm; config change se pehle `.bak` backup.
- **Fail-soft:** jo distro pe nahi hai uska fallback (neofetch → fastfetch → bluefetch).
- **No bloat:** ek bash file, zero runtime dependency.

> ⚠️ `blue ssh harden` / `blue ssh port` SSH access badal dete hain — pehle key test karo.
> Har change se pehle config backup banta hai.

---

## 🧩 Apna command add karna

```bash
cmd_hello() {
  step "Hello"
  ok "Namaste ${1:-duniya} 👋"
}
# main() ke case me:
#   hello)  cmd_hello "${CMD_ARGS[@]}" ;;
```

```bash
blue hello rahul
```

---

## 🐛 Troubleshooting

| Problem | Fix |
|---|---|
| `blue: command not found` | `hash -r` ya naya shell kholo |
| `permission denied` | system commands ke liye `sudo blue ...` |
| `bluefetch` colors nahi | 256-color terminal use karo, ya `--no-color` |
| public IP `N/A` | server ka outbound HTTP blocked hai |
| app installer fail | URL check karo: `blue apps` (log install ke baad dikhta hai) |

---

## 📄 License

MIT — [LICENSE](LICENSE) dekho.

Bana hua pyar se, VPS ke liye 💙
