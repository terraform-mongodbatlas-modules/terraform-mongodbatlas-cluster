module "cluster" {
  source = "../.."

  auto_scaling = {
    compute_enabled = false
  }
  instance_size   = "M40"
  ebs_volume_type = "PROVISIONED" # provisioned IOPS storage, needed to set a custom disk_iops on AWS M40
  disk_iops       = 3500          # the allowed range depends on the disk size
  name            = "single-region-sharded"
  project_id      = var.project_id
  cluster_type    = "SHARDED"
  regions = [
    {
      name       = "US_EAST_1"
      node_count = 3
      shard_name = "s1"
      }, {
      name       = "US_EAST_1"
      node_count = 3
      shard_name = "s2"
    }
  ]
  provider_name = "AWS"

  tags = var.tags
}

output "cluster" {
  value = module.cluster
}
