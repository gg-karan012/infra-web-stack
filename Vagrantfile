
Vagrant.configure("2") do |config|

  config.vm.box = "ubuntu/jammy64"

  # Set staging VM hostname
  config.vm.hostname = "web-stage-01"

  # Configure private network
  config.vm.network "private_network", ip: "192.168.56.31"

  # Automatically execute provisioning script
  config.vm.provision "shell", path: "scripts/provision_web.sh"

end
