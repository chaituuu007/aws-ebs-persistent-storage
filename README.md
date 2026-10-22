# Experiment 10: Manage Persistent Storage Using Amazon EBS

## Aim
To study the creation, attachment, configuration, snapshot, and restoration of Amazon Elastic Block Store (EBS) volumes for persistent storage with EC2 instances.

## Tasks Covered
- **Task 1:** Create a 1 GiB EBS Volume in the instance Availability Zone.
- **Task 2:** Attach the volume to an EC2 Linux instance.
- **Task 3:** Connect to the instance via EC2 Instance Connect.
- **Task 4:** Configure the filesystem, mount to `/mnt/data-store`, and verify data.
- **Task 5:** Create an EBS snapshot for backup.
- **Task 6:** Restore the snapshot to a new volume and mount to verify persistence.

## Automated Setup Script
Run `setup-ebs.sh` on your EC2 Linux instance to automate filesystem formatting and mounting.
