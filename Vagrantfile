
Vagrant.configure("2") do |config|

  # Base operating system
  config.vm.box = "ubuntu/jammy64"

  # Hostname
  config.vm.hostname = "web-dev-01"

  # Private network
  config.vm.network "private_network",
    ip: "192.168.56.21"

  # Shared folder between Windows host and Ubuntu VM
  config.vm.synced_folder ".", "/vagrant"

  # VirtualBox configuration
  config.vm.provider "virtualbox" do |vb|
    vb.name = "web-dev-01"
    vb.memory = 2048
    vb.cpus = 2
  end

end
