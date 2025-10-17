#!/bin/bash
# 系统监控脚本

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 显示系统信息
show_system_info() {
    echo -e "${GREEN}=== 系统信息 ===${NC}"
    echo "主机名: $(hostname)"
    echo "系统: $(uname -s)"
    echo "内核版本: $(uname -r)"
    echo "运行时间: $(uptime | awk '{print $3}' | sed 's/,//')"
}

# 显示内存使用
show_memory_usage() {
    echo -e "${GREEN}=== 内存使用 ===${NC}"
    free -h | awk '
    /Mem:/ {
        printf "总内存: %s, 已用: %s, 剩余: %s\n", $2, $3, $4
    }'
}

# 显示磁盘使用
show_disk_usage() {
    echo -e "${GREEN}=== 磁盘使用 ===${NC}"
    df -h / | awk '
    NR==2 {
        printf "磁盘使用: %s/%s (%s)\n", $3, $2, $5
    }'
}

# 主菜单
main_menu() {
    while true; do
        echo
        echo "=== 系统监控菜单 ==="
        echo "1. 显示系统信息"
        echo "2. 显示内存使用"
        echo "3. 显示磁盘使用"
        echo "4. 显示所有信息"
        echo "5. 退出"
        read -p "请选择 [1-5]: " choice
        
        case $choice in
            1) show_system_info ;;
            2) show_memory_usage ;;
            3) show_disk_usage ;;
            4) 
                show_system_info
                show_memory_usage  
                show_disk_usage
                ;;
            5) 
                echo "再见!"
                exit 0
                ;;
            *) echo "无效选择" ;;
        esac
    done
}

# 脚本入口
if [ $# -eq 0 ]; then
    main_menu
else
    case $1 in
        system) show_system_info ;;
        memory) show_memory_usage ;;
        disk) show_disk_usage ;;
        all) 
            show_system_info
            show_memory_usage
            show_disk_usage
            ;;
        *) echo "用法: $0 [system|memory|disk|all]" ;;
    esac
fi
