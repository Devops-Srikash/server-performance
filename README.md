# Server Performance Stats

This project provides a simple Bash script (`server-stats.sh`) to analyze basic server performance metrics.  
It is designed to run on any Linux server and gives a quick snapshot of CPU, memory, disk usage, and top processes.

---

## 📊 Features
- **Total CPU usage** (percentage used)
- **Memory usage** (total, used, free, and percentage)
- **Disk usage** (total, used, free, and percentage)
- **Top 5 processes by CPU usage**
- **Top 5 processes by memory usage**

---

## ⚙️ Requirements
- Linux environment
- Basic system utilities:
  - `top`
  - `free`
  - `df`
  - `ps`
  - `awk`
  - `bc`

*(Most of these are preinstalled on standard Linux distributions. If not, install them using your package manager.)*

---

## 🚀 How to Run

1. **Clone the repository**
   git clone https://github.com/srikash06/server-performance.git
2. cd server-performance
3. chmod 777 -R server-stats.sh
4. ./server-stats.sh


project URL:
https://roadmap.sh/projects/server-stats
