# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-22.04"
  config.vm.network "private_network", ip: "10.17.8.2"

  config.vm.provider "virtualbox" do |vb|
    vb.memory = "2048"
    vb.cpus   = 2
  end

  config.vm.hostname = "postgresql17-cis"
  config.vm.synced_folder ".", "/vagrant", disabled: true

  config.vm.provision "shell", name: "install_postgres", path: "tests/install-postgres.sh"

  config.vm.provision "ansible" do |ansible|
    ansible.playbook  = "site.yml"
    ansible.limit     = "all"
  end
end
