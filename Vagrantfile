IMAGE_NAME = "bento/almalinux-10"

Vagrant.configure("2") do |config|
    config.ssh.insert_key = false

    config.vm.provider "virtualbox" do |v|
        v.memory = 1024
        v.cpus = 1
    end

    config.vm.define "alma" do |alma|
        alma.vm.box = IMAGE_NAME
        alma.vm.box_version = "202510.26.0"
        alma.vm.network "forwarded_port", guest: 22, host: 2201, host_ip: "127.0.0.1"
        alma.vm.network "forwarded_port", guest: 80, host: 8001, host_ip: "127.0.0.1"
        alma.vm.hostname = "zabbix-server"
    end

# Načtení a provedení scriptu install-zabbix-agent2.sh
config.vm.provision "shell", path: "install-zabbix-agent2.sh"

# Načtení a provedení scriptu configure-zabbix-agent2.sh
config.vm.provision "shell", path: "install-zabbix-server.sh"

end
