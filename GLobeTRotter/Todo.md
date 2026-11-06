# Todo for GLobeTRotter

- Create GLTR Walkthrough
    - ✓ Gather Screenshots
    - Make PPT slidedeck covering:
        - ✓ GLTR vpn connection
        - ✓ How to get to the homepage
        - ✓ What the Resources are
        - Account info
- ✓ Modify Homepage to have Columns for:
    - EIT
    - RCT
    - ECT
    - SST
- ✓ Segment Proxmox by Roles
    - EIT (RBY)
    - RCT (RB)
    - SST (Y)
- ✓ Add 3 Analyst workstations for SST
    - Ubuntu
    - proxmox access
        - sst :: supersecretteam
    - analyst :: servingserioustips (supersecretteam)
- Add a Docker Ubuntu Station (use container options)
- Update .vimrc and .zshrc files to account for x-*
- Cleanup Pasteables Doc





# Thoughts
- Walkthrough
    - Linux:
        - ZT ID: ae10e2b50a3c4153
            - Download:> curl -s https://install.zerotier.com | sudo bash
            - Connect:> sudo zerotier-cli join ae10e2b50a3c4153
                - Send Device ID to EIT (POC WO1 Franco)
            - Usefull:
                - sudo zerotier-cli status       # Get device ID
                - sudo zerotier-cli listnetworks # List all connected networks
                - sudo systemctl start zerotier-one; sudo systemctl enable zerotier-one # Enable ZT on boot
            - !! to kill: systemctl stop zeroteir-one
    - Windows:
        - Hakim Got it
    - Homepage:
        - What is what:
            - NextCloud: Self-hosted file sync, sharing, and collaboration suite (a private alternative to Google Drive/Office 365).
                - ECT :: easycyberteam
            - Element: Secure, decentralized team chat and messaging client built on the Matrix protocol (Like Discord or Slack).
            - OpenProject: Self-hosted project management and planning platform (tasks, Gantt charts, agile boards).
            - GitLab: Self-hosted Git repository hosting with built-in CI/CD, issue tracking, and DevOps tooling.
    - Segment Proxmox by Roles
        - SST
    - Add a Docker Ubuntu Station (use container options)
- [[ Homepage cleanup
    - EIT: (RBY)
        - NextCloud
        - OpenProject
        - Proxmox
        - OpnSense
        - Sophos
    - ECT:
        - NextCloud
        - OpenProject
        - Element
        - GitLab
    - RCT: (Red and Blue)
        - Proxmox
        - NextCloud
        - OpenProject
        - Element
        - GitLab
    - SST: (Blue and Yellow)
        - NextCloud
        - Element
        - Proxmox -> Ubuntu Machines (4GB ram/what can be used for storage) ]]


