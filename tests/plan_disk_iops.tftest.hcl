mock_provider "mongodbatlas" {}

variables {
  project_id = "000000000000000000000000"
}

# The module does not restrict which cloud providers, instance sizes, or volume types accept disk_iops.
# Atlas validates those combinations, see the disk_iops and ebs_volume_type variable descriptions.

run "azure_root_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name          = "tf-test-disk-iops-azure-root"
    project_id    = var.project_id
    provider_name = "AZURE"
    cluster_type  = "REPLICASET"
    instance_size = "M40"
    disk_iops     = 4000
    auto_scaling  = { compute_enabled = false }
    regions       = [{ name = "US_EAST_2", node_count = 3 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 4000
    error_message = "Azure electable_specs.disk_iops should be the root disk_iops"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.instance_size == "M40"
    error_message = "Azure electable_specs.instance_size should be M40"
  }
}

run "azure_region_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name          = "tf-test-disk-iops-azure-region"
    project_id    = var.project_id
    provider_name = "AZURE"
    cluster_type  = "REPLICASET"
    instance_size = "M40"
    auto_scaling  = { compute_enabled = false }
    regions       = [{ name = "US_EAST_2", node_count = 3, node_count_read_only = 1, disk_iops = 5000 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 5000
    error_message = "Azure electable_specs.disk_iops should be the region disk_iops"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].read_only_specs.disk_iops == 5000
    error_message = "Azure read_only_specs.disk_iops should be the region disk_iops"
  }
}

run "aws_provisioned_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-disk-iops-aws-provisioned"
    project_id      = var.project_id
    provider_name   = "AWS"
    cluster_type    = "REPLICASET"
    instance_size   = "M30"
    disk_iops       = 3500
    ebs_volume_type = "PROVISIONED"
    auto_scaling    = { compute_enabled = false }
    regions         = [{ name = "US_EAST_1", node_count = 3 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 3500
    error_message = "AWS electable_specs.disk_iops should be the root disk_iops"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "PROVISIONED"
    error_message = "AWS electable_specs.ebs_volume_type should be PROVISIONED"
  }
}

run "aws_gen2_standard_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-disk-iops-aws-gen2-standard"
    project_id      = var.project_id
    provider_name   = "AWS"
    cluster_type    = "REPLICASET"
    instance_size   = "M30_GEN_2"
    disk_iops       = 6000
    ebs_volume_type = "STANDARD"
    auto_scaling    = { compute_enabled = false }
    regions         = [{ name = "US_EAST_1", node_count = 3 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 6000
    error_message = "AWS Gen2 electable_specs.disk_iops should be the root disk_iops with STANDARD volumes"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "STANDARD"
    error_message = "AWS Gen2 electable_specs.ebs_volume_type should be STANDARD"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.instance_size == "M30_GEN_2"
    error_message = "AWS Gen2 electable_specs.instance_size should be M30_GEN_2"
  }
}

run "aws_gen2_high_performance_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-disk-iops-aws-gen2-high-perf"
    project_id      = var.project_id
    provider_name   = "AWS"
    cluster_type    = "REPLICASET"
    instance_size   = "M40_GEN_2"
    disk_iops       = 8000
    ebs_volume_type = "HIGH_PERFORMANCE"
    auto_scaling    = { compute_enabled = false }
    regions         = [{ name = "US_EAST_1", node_count = 3 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 8000
    error_message = "AWS Gen2 electable_specs.disk_iops should be the root disk_iops with HIGH_PERFORMANCE volumes"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "HIGH_PERFORMANCE"
    error_message = "AWS Gen2 electable_specs.ebs_volume_type should be HIGH_PERFORMANCE"
  }
}

run "gcp_gen2_disk_iops" {
  command = plan
  module { source = "./." }

  variables {
    name          = "tf-test-disk-iops-gcp-gen2"
    project_id    = var.project_id
    provider_name = "GCP"
    cluster_type  = "REPLICASET"
    instance_size = "M30_GEN_2"
    disk_iops     = 6000
    auto_scaling  = { compute_enabled = false }
    regions       = [{ name = "CENTRAL_US", node_count = 3 }]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 6000
    error_message = "GCP Gen2 electable_specs.disk_iops should be the root disk_iops"
  }
}

run "region_disk_iops_overrides_root" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-disk-iops-region-override"
    project_id      = var.project_id
    provider_name   = "AWS"
    cluster_type    = "SHARDED"
    instance_size   = "M30"
    disk_iops       = 3500
    ebs_volume_type = "PROVISIONED"
    auto_scaling    = { compute_enabled = false }
    regions = [
      { name = "US_EAST_1", node_count = 3, shard_name = "s1", disk_iops = 4000 },
      { name = "US_EAST_1", node_count = 3, shard_name = "s2" },
    ]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.disk_iops == 4000
    error_message = "regions[*].disk_iops should override the root disk_iops"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[1].region_configs[0].electable_specs.disk_iops == 3500
    error_message = "regions without disk_iops should use the root disk_iops"
  }
}

# ebs_volume_type is an AWS-only attribute. Atlas returns it empty for Azure and GCP regions and the apply fails with
# "Provider produced inconsistent result after apply", so the module uses the root value only for AWS regions.

run "multi_cloud_root_ebs_volume_type_only_on_aws_regions" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-ebs-multi-cloud"
    project_id      = var.project_id
    cluster_type    = "REPLICASET"
    instance_size   = "M10"
    ebs_volume_type = "STANDARD"
    auto_scaling    = { compute_enabled = false }
    regions = [
      { name = "US_EAST_1", node_count = 2, node_count_read_only = 1, node_count_analytics = 1, provider_name = "AWS" },
      { name = "US_EAST_2", node_count = 1, node_count_read_only = 1, node_count_analytics = 1, provider_name = "AZURE" },
      { name = "CENTRAL_US", node_count_read_only = 1, provider_name = "GCP" },
    ]
  }

  assert {
    condition = alltrue([
      mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "STANDARD",
      mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].read_only_specs.ebs_volume_type == "STANDARD",
      mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].analytics_specs.ebs_volume_type == "STANDARD",
    ])
    error_message = "AWS region specs should use the root ebs_volume_type"
  }

  assert {
    condition     = local.region_ebs_volume_types == [["STANDARD", null, null]]
    error_message = "Azure and GCP regions should not use the root ebs_volume_type"
  }
}

run "azure_root_ebs_volume_type_not_used" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-ebs-azure-root"
    project_id      = var.project_id
    provider_name   = "AZURE"
    cluster_type    = "REPLICASET"
    instance_size   = "M10"
    ebs_volume_type = "STANDARD"
    auto_scaling    = { compute_enabled = false }
    regions         = [{ name = "US_EAST_2", node_count = 3 }]
  }

  assert {
    condition     = local.region_ebs_volume_types == [[null]]
    error_message = "Azure regions should not use the root ebs_volume_type"
  }
}

run "region_ebs_volume_type_overrides_root" {
  command = plan
  module { source = "./." }

  variables {
    name            = "tf-test-ebs-region-override"
    project_id      = var.project_id
    provider_name   = "AWS"
    cluster_type    = "SHARDED"
    instance_size   = "M30"
    ebs_volume_type = "STANDARD"
    auto_scaling    = { compute_enabled = false }
    regions = [
      { name = "US_EAST_1", node_count = 3, shard_name = "s1", ebs_volume_type = "PROVISIONED" },
      { name = "US_EAST_1", node_count = 3, shard_name = "s2" },
    ]
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "PROVISIONED"
    error_message = "regions[*].ebs_volume_type should override the root ebs_volume_type"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[1].region_configs[0].electable_specs.ebs_volume_type == "STANDARD"
    error_message = "regions without ebs_volume_type should use the root ebs_volume_type"
  }
}

run "region_ebs_volume_type_on_azure_region_fails" {
  command = plan
  expect_failures = [
    mongodbatlas_advanced_cluster.this
  ]
  module { source = "./." }

  variables {
    name          = "tf-test-ebs-azure-region"
    project_id    = var.project_id
    cluster_type  = "REPLICASET"
    instance_size = "M10"
    auto_scaling  = { compute_enabled = false }
    regions = [
      { name = "US_EAST_1", node_count = 2, provider_name = "AWS", ebs_volume_type = "STANDARD" },
      { name = "US_EAST_2", node_count = 1, provider_name = "AZURE", ebs_volume_type = "STANDARD" },
    ]
  }
}

run "region_ebs_volume_type_on_gcp_root_provider_fails" {
  command = plan
  expect_failures = [
    mongodbatlas_advanced_cluster.this
  ]
  module { source = "./." }

  variables {
    name          = "tf-test-ebs-gcp-region"
    project_id    = var.project_id
    provider_name = "GCP"
    cluster_type  = "REPLICASET"
    instance_size = "M10"
    auto_scaling  = { compute_enabled = false }
    regions       = [{ name = "CENTRAL_US", node_count = 3, ebs_volume_type = "STANDARD" }]
  }
}

run "root_disk_iops_with_compute_auto_scaling_fails" {
  command = plan
  expect_failures = [
    mongodbatlas_advanced_cluster.this
  ]
  module { source = "./." }

  variables {
    name          = "tf-test-disk-iops-auto-scaling-root"
    project_id    = var.project_id
    provider_name = "AWS"
    cluster_type  = "REPLICASET"
    disk_iops     = 3500
    regions       = [{ name = "US_EAST_1", node_count = 3 }]
  }
}

run "region_disk_iops_with_compute_auto_scaling_fails" {
  command = plan
  expect_failures = [
    mongodbatlas_advanced_cluster.this
  ]
  module { source = "./." }

  variables {
    name          = "tf-test-disk-iops-auto-scaling-region"
    project_id    = var.project_id
    provider_name = "AWS"
    cluster_type  = "REPLICASET"
    regions       = [{ name = "US_EAST_1", node_count = 3, disk_iops = 3500 }]
  }
}
