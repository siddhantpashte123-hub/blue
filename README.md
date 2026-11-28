# 🔵 blue — VPS ka jhatpat toolkit

Ek hi command se poora VPS manage karo. `blue` ek chhota (single-file) bash CLI hai jo
naye VPS pe boring setup kaam — update, install, monitoring, firewall, docker, speedtest —
sab `blue <something>` me convert kar deta hai.

```bash
blue update      # apt update + upgrade
blue neofetch    # neofetch install + chalao
blue doctor      # server ki health check
```

No dependencies. No Python. No Node. Sirf bash. 💙

---

## ⚡ 1-Click Install

```bash
curl -fsSL https://raw.githubusercontent.com/siddhantpashte123-hub/blue/main/install.sh | sudo bash
```

Bas. `blue` install ho jaata hai aur `/usr/local/bin/blue` pe ready hota hai.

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

## 🚀 Turant try karo

```bash
blue            # interactive menu (beginner friendly)
blue info       # system panel (built-in neofetch jaisa)
blue help       # saare commands
```

---

## 📋 Commands

### CORE
| Command | Kya karta hai |
|---|---|
| `blue update` | package list refresh + upgrade (`apt update` + `apt upgrade`) |
| `blue upgrade` | full / dist-upgrade |
| `blue install <pkg...>` | koi bhi package install (`blue install nginx git`) |
| `blue remove <pkg...>` | package remove |
| `blue search <term>` | package search |
| `blue neofetch` | neofetch install karke chalao (na mile to fastfetch → built-in panel) |
| `blue info` | system info panel |

### 🖥️ SYSTEM
| Command | Kya karta hai |
|---|---|
| `blue doctor` | health check — disk, RAM, swap, services, firewall, updates, NTP |
| `blue cpu` | load + top CPU processes |
| `blue mem` | RAM usage + top RAM users |
| `blue disk` | disk usage + bade folders |
| `blue ports` | kaun se port khule hain (`ss -tulpn`) |
| `blue services` | failed systemd services |
| `blue logs [service]` | journal logs (`blue logs nginx`) |
| `blue top` | htop (auto install) |
| `blue clean` | cache + purane logs + docker junk clean |
| `blue swap 2G` | swapfile banao (size: `512M`, `1G`, `4G`) |
| `blue time Asia/Kolkata` | timezone set |
| `blue hostname myvps` | hostname change |
| `blue user add rahul` | sudo user banao |
| `blue user del rahul` | user hatao |
| `blue backup /etc` | tar.gz backup (`/root/blue-backups/`) |
| `blue reboot` | safe reboot (confirm ke saath) |

### 🌐 NETWORK
| Command | Kya karta hai |
|---|---|
| `blue ip` | private + public IP, gateway, SSH line |
| `blue speedtest` | Ookla speedtest install + run |
| `blue bench` | disk read/write + network download benchmark |
| `blue ping google.com` | ping test |
| `blue portcheck 1.2.3.4 80` | remote port khula hai ya nahi |
| `blue dns example.com` | A / AAAA / MX / NS / TXT records |
| `blue trace google.com` | traceroute |
| `blue bbr` | BBR + fq tuning (speed boost) |

### 🔒 SECURITY
| Command | Kya karta hai |
|---|---|
| `blue firewall status` | ufw status |
| `blue firewall on` | ufw enable (22/tcp allow ke saath) |
| `blue firewall allow 8080` | port allow |
| `blue firewall deny 3306` | port block |
| `blue ssh` | SSH info (port, root login, password auth) |
| `blue ssh harden` | key-only login (root key hona zaroori hai) |
| `blue ssh port 2222` | SSH port change + firewall allow |
| `blue fail2ban` | brute-force protection install + enable |

### 📦 STACKS
| Command | Kya karta hai |
|---|---|
| `blue docker` | Docker + compose plugin + user ko docker group me |
| `blue node` | Node.js LTS (default 22, ya `blue node 20`) |
| `blue python` | python3 + pip + venv + build-essential |
| `blue nginx` | nginx install + enable |
| `blue tools` | essentials: git, curl, htop, nano, jq, tmux, neofetch... |

### ⚙️ MISC
| Command | Kya karta hai |
|---|---|
| `blue menu` | interactive menu |
| `blue version` | version |
| `blue self-update` | latest blue |
| `blue help` | help screen |

**Flags:** `-y` / `--yes` (bina puche chalao), `--no-color`, `-h`, `-v`

```bash
sudo blue update -y
sudo blue install nginx git -y
```

---

## 🧠 Design notes

- **Distro-agnostic:** `apt`, `dnf`, `yum`, `pacman`, `apk`, `zypper` — sab detect hote hain.
- **Safety first:** har destructive kaam se pehle confirm, `-y` se skip. Config change se pehle `.bak` backup.
- **Fail-soft:** jo cheez distro pe available nahi hai, uske liye fallback (jaise `neofetch` → `fastfetch` → built-in panel).
- **No bloat:** ek bash file, koi runtime dependency nahi. Chaho to padh lo, chaho to badal do.

> ⚠️ `blue ssh harden` aur `blue ssh port` jaise commands apni SSH access badal dete hain —
> pehle apni key test karo, warna lock-out ho sakta hai. Har command config backup banata hai.

---

## 🧩 Apna command add karna

`blue` file kholo, ek function banao aur `main()` ke `case` me ek line add kar do:

```bash
cmd_hello() {
  step "Hello"
  ok "Namaste ${1:-duniya} 👋"
}
# main() me:
#   hello)  cmd_hello "${CMD_ARGS[@]}" ;;
```

```bash
blue hello rahul
```

---

## 🐛 Troubleshooting

| Problem | Fix |
|---|---|
| `blue: command not found` | `hash -r`, ya naya shell kholo (`/usr/local/bin` PATH me hona chahiye) |
| `permission denied` | system commands ke liye `sudo blue ...` |
| neofetch install nahi ho raha | naye Debian me neofetch hata diya gaya hai — `blue info` built-in panel use karti hai |
| public IP `N/A` | server ka outbound HTTP blocked hai |
| speedtest download fail | `curl` blocked — official repo route automatic try hota hai |

---

## 📄 License

MIT — [LICENSE](LICENSE) dekho.

Bana hua pyar se, VPS ke liye 💙
