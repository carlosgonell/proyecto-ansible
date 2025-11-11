FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Instalar SSH y sudo
RUN apt update && apt install -y openssh-server sudo net-tools

# Crear usuario ansible con contraseña 'ansible'
RUN useradd -m -s /bin/bash ansible && echo "ansible:ansible" | chpasswd

# Dar privilegios sudo sin password
RUN usermod -aG sudo ansible && echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Configurar SSH
RUN mkdir /var/run/sshd
EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
