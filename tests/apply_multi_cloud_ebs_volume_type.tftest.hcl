# Verifies a multi-cloud cluster can set the root ebs_volume_type. Atlas returns the attribute empty for
# regions that are not AWS, so sending it there fails the apply with "Provider produced inconsistent
# result after apply". The module uses the root value for AWS regions only.
# Requires real Atlas credentials -- creates a real M10 cluster, not part of unit-plan-tests.

run "generate_name" {
  module { source = "./tests/random_name_generator" }
}

run "create_project" {
  module { source = "./tests/project_generator" }

  variables {
    project_name = "test-acc-tf-p-${run.generate_name.name_project}" # DO NOT EDIT, prefix used by cleanup-test-env.yml
  }
}

run "multi_cloud_cluster_with_root_ebs_volume_type" {
  command = apply
  module { source = "./." }

  variables {
    name            = "tf-test-multi-cloud-ebs"
    project_id      = run.create_project.project_id
    cluster_type    = "REPLICASET"
    instance_size   = "M10"
    ebs_volume_type = "STANDARD"
    regions = [
      { name = "US_EAST_1", node_count = 2, provider_name = "AWS" },
      { name = "US_EAST_2", node_count = 1, provider_name = "AZURE" },
    ]
    auto_scaling = {
      compute_enabled = false
    }
    retain_backups_enabled = false
    backup_enabled         = false
    pit_enabled            = false
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[0].electable_specs.ebs_volume_type == "STANDARD"
    error_message = "The AWS region should use the root ebs_volume_type"
  }

  assert {
    condition     = mongodbatlas_advanced_cluster.this.replication_specs[0].region_configs[1].electable_specs.ebs_volume_type != "STANDARD"
    error_message = "The Azure region should not use the root ebs_volume_type"
  }
}
