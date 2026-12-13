Vagrant.configure("2") do |config|

  # Base operating system
  config.vm.box = "ubuntu/jammy64"

  # Hostname
  config.vm.hostname = "web-dev-01"

  # Private network
  config.vm.network "private_network",
    ip: "192.168.56.21"

  # VirtualBox configuration
  config.vm.provider "virtualbox" do |vb|

    # Virtual machine name
    vb.name = "web-dev-01"

    # Hardware resources
    vb.memory = 2048
    vb.cpus = 2

  end

end
