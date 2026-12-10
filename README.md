# Experiment 10: Manage Persistent Storage Using Amazon EBS

![aws ebs persistent storage project overview](https://raw.githubusercontent.com/chaituuu007/aws-ebs-persistent-storage/main/assets/project-overview.svg)
A hands-on lab guide for creating, attaching, formatting, mounting, snapshotting and restoring an Amazon Elastic Block Store (EBS) volume for an EC2 Linux instance.

## Aim

Understand how EBS provides persistent block storage independently of the lifecycle of an EC2 instance.

## Tasks

1. Create a small EBS volume in the same Availability Zone as the EC2 instance.
2. Attach the volume to the instance.
3. Identify the new block device using `lsblk`.
4. Create a filesystem and mount it at `/mnt/data-store`.
5. Write and verify a test file.
6. Create an EBS snapshot.
7. Create a new volume from the snapshot, attach it and verify the test file.

## Requirements

- An AWS account or approved AWS lab environment.
- A disposable Linux EC2 instance.
- An EBS test volume in the instance's Availability Zone.
- Basic Linux shell knowledge.

## Run the setup script

Review `setup-ebs.sh` before running. It is designed to format the device you explicitly identify. Formatting destroys existing data on the selected device, so use only a newly created, empty test volume.

```bash
chmod +x setup-ebs.sh
./setup-ebs.sh
```

The script displays available devices and asks for an explicit confirmation before formatting.

## Manual verification commands

```bash
lsblk
df -h
sudo mkdir -p /mnt/data-store
```

After identifying the correct new device, follow the manual steps in [Experiment 10](https://github.com/chaituuu007/aws-cloud-computing-lab/blob/main/Experiment-10-Amazon-EBS.md).

## Safety

- Never guess the device name.
- Never format the root disk or a mounted device.
- Verify the selected device has no partitions or important data.
- AWS resources may incur charges; remove test resources after the lab.

## Result status

The repository contains the procedure and setup script. The AWS experiment has not been independently executed or verified in this repository yet. Add screenshots and observed output after completing it in an AWS lab.

## Learning outcomes

EC2/EBS integration, Linux block devices, filesystem mounting, snapshots and basic backup/recovery concepts.
