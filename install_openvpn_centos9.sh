#!/bin/bash
# ===========================================
#  Cài đặt OpenVPN Access Server cho CentOS 9
# ===========================================

echo "🚀 Bắt đầu cài đặt OpenVPN Access Server..."
sleep 1

# Cập nhật hệ thống
dnf -y update

# Cài wget (nếu chưa có)
dnf install -y wget

# Thêm repo chính thức OpenVPN cho EL9
wget -O /tmp/as-repo-openvpn-release-el9.rpm https://as-repository.openvpn.net/as-repo-openvpn-release-el9.rpm

# Cài repo và OpenVPN Access Server
dnf install -y /tmp/as-repo-openvpn-release-el9.rpm
dnf install -y openvpn-as

# Hoàn tất
IP=$(hostname -I | awk '{print $1}')
echo "✅ Cài đặt hoàn tất!"
echo "Truy cập giao diện quản trị: https://$IP:943/admin"
echo "Truy cập giao diện người dùng: https://$IP:943/"
echo "Tài khoản mặc định: openvpn"
echo "👉 Đặt mật khẩu cho user openvpn bằng lệnh: sudo passwd openvpn"
