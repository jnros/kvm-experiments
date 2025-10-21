# KVM/QEMU Experiments

![Multi-VM Setup](omarchy-kvm-qemu-two-alpine-hosts.png)

## Scripts
- 'create-vm.sh' - Create Alpine Linux VM with KVM/QEMU
- 'list-vms.sh' - List all VMs
## Built
- KVM / QEMU host on Arch
- Two guest VMs running Alpine Linux
## Learned
- VFIO device passthrough setup
- IOMMU group config
- Debugging RMRR reservation conflicts
- Multi-VM networking

Built custom kernel (6.x) and debugged GPU passthrough conflicts