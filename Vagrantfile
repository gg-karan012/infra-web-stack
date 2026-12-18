
Vagrant.configure("2") do |config|

  config.vm.box = "ubuntu/jammy64"

  # Node 1: Web Server
  config.vm.define "web" do |web|
    web.vm.hostname = "web-prod-01"
    web.vm.network "private_network", ip: "192.168.56.41"

    web.vm.provider "virtualbox" do |vb|
      vb.name = "web-prod-01"
      vb.memory = 1024
      vb.cpus = 1
    end

    web.vm.provision "shell",
      path: "scripts/provision_web.sh"
  end

  # Node 2: Database Server
  config.vm.define "db" do |db|
    db.vm.hostname = "db-prod-01"
    db.vm.network "private_network", ip: "192.168.56.42"

    db.vm.provider "virtualbox" do |vb|
      vb.name = "db-prod-01"
      vb.memory = 1024
      vb.cpus = 1
    end

    db.vm.provision "shell",
      path: "scripts/provision_db.sh"
  end

end
