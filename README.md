# CICFlowMeter — Installer scripts

This repository contains two convenience installer scripts to set up and build CICFlowMeter on Linux distributions:

- `install_CiCFlowMeter_Ubuntu.sh` — for Ubuntu / Debian-based systems
- `install_CiCFlowMeter_Arch.sh` — for Arch Linux

Both scripts perform the following high-level steps:

1. Install system dependencies (Java 8, Maven, Gradle, tcpdump/libpcap).
2. Clone the official CICFlowMeter repository from GitHub (https://github.com/UNBCIC/CICFlowMeter.git) if not already present.
3. Install the bundled `jnetpcap.jar` into the local Maven repository using `mvn install:install-file`.
4. Build CICFlowMeter with `mvn package`.
5. Print an example usage command to run the CICFlowMeter CLI.

Important notes and prerequisites

- Java 8 is required (scripts request openjdk-8/jdk8). Ensure `java -version` reports Java 1.8.
- Maven and Gradle are required to build and install the jnetpcap artifact.
- Root privileges (sudo) are needed for installing packages and for running CICFlowMeter when it needs raw packet access.
- The scripts assume an internet connection for `apt`, `pacman`, and `git clone` and will clone from GitHub into the current working directory.

Files created by the scripts

The repository will be cloned into a directory named `CICFlowMeter` (in the directory where you run the script). The jnetpcap install step expects to find `jnetpcap.jar` at `CICFlowMeter/jnetpcap/linux/jnetpcap-1.4.r1425/jnetpcap.jar`.

How to run the installer scripts

Linux native (Ubuntu/Debian):

```bash
# give the script execute permission then run it
chmod +x install_CiCFlowMeter_Ubuntu.sh
./install_CiCFlowMeter_Ubuntu.sh
```

Arch Linux:

```bash
chmod +x install_CiCFlowMeter_Arch.sh
./install_CiCFlowMeter_Arch.sh
```

Running from Windows (WSL) — recommended approach if you're on Windows:

1. Install and open WSL (Ubuntu recommended) or use an appropriate Linux VM/container.
2. From PowerShell you can run the Ubuntu script in WSL. Example (adjust path if different):

```powershell
wsl bash -lc "cd /mnt/c/Code/'New folder' && bash install_CiCFlowMeter_Ubuntu.sh"
```

Notes about the example run command for CICFlowMeter

After a successful build, the scripts print an example command to run CICFlowMeter. The example uses `sudo` and sets `-Djava.library.path` to the jnetpcap native library folder. Example from the scripts:

```bash
cd CICFlowMeter
sudo java -Djava.library.path=jnetpcap/linux/jnetpcap-1.4.r1425 -cp target/CICFlowMeterV3-0.0.4-SNAPSHOT.jar cic.cs.unb.ca.ifm.Cmd "input.pcap" "output.csv"
```

Replace `input.pcap` and `output.csv` with your input PCAP and desired output path.

Troubleshooting

- If the `jnetpcap.jar` file is missing, ensure the file exists at `CICFlowMeter/jnetpcap/linux/jnetpcap-1.4.r1425/jnetpcap.jar` inside the cloned repo. If it isn't present, you may need to obtain it manually or verify the repository contents.
- If Maven fails to build, run `mvn -X package` inside `CICFlowMeter` to get more verbose diagnostics.
- If package installs fail, re-run the script or install the packages manually (`apt install` or `pacman -S`).

Security and safety

- The scripts use `sudo` for package installation and for running the built tool (when capturing packets). Only run these scripts on machines you trust.
- Review the scripts before running them to ensure they match your security policies.

What I changed

- Added this `README.md` summarizing the installer scripts, their steps, prerequisites, usage, and troubleshooting tips.

If you'd like, I can:

- Add a small wrapper that checks for required commands (java, mvn, git) and prints clearer pre-check errors before running the core steps.
- Generate a short test script or minimal verification step after build to ensure the artifact exists in `target/`.

