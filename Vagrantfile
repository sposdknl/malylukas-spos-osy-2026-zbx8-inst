IMAGE_NAME = "bento/centos-stream-10"

Vagrant.configure("2") do |config|
    config.ssh.insert_key = false

    config.vm.provider "virtualbox" do |v|
        v.memory = 4096
        v.cpus = 2
    end

    config.vm.define "centos" do |alma|
        alma.vm.box = IMAGE_NAME
        alma.vm.network "forwarded_port", guest: 22, host: 2201, host_ip: "127.0.0.1"
        alma.vm.network "forwarded_port", guest: 80, host: 8001, host_ip: "127.0.0.1"
        alma.vm.hostname = "zabbix-server"
    end

# Import souboru 
config.vm.provision "file", source: "zabbix.conf.php", destination: "/vagrant/zabbix.conf.php"

# Načtení a provedení scriptu configure-zabbix-agent2.sh
config.vm.provision "shell", path: "install-zabbix-server.sh"

# Načtení a provedení scriptu install-zabbix-agent2.sh
config.vm.provision "shell", path: "install-zabbix-agent2.sh"

end
