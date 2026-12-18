# MongoDB Atlas Cluster Module

This module simplifies the MongoDB Atlas cluster resource. Obtain more granular control by replacing simplified attributes with the standard resource attributes defined in [`mongodbatlas_advanced_cluster`](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs/resources/advanced_cluster).

<!-- BEGIN_TOC -->
<!-- @generated
WARNING: This section is auto-generated. Do not edit directly.
Changes will be overwritten when documentation is regenerated.
Run 'just gen-readme' to regenerate. -->
- [Module Commitment](#module-commitment)
- [Getting Started](#getting-started)
- [Getting Started Examples](#getting-started-examples)
- [Examples](#examples)
- [Cluster Topology Configuration](#cluster-topology-configuration)
- [Requirements](#requirements)
- [Providers](#providers)
- [Resources](#resources)
- [Required Variables](#required-variables)
- [Cluster Topology Option 1 - `regions` Variables](#cluster-topology-option-1---regions-variables)
- [Cluster Topology Option 2 - `replication_specs` Variables](#cluster-topology-option-2---replication_specs-variables)
- [Production Recommendations (Enabled By Default)](#production-recommendations-enabled-by-default)
- [Production Recommendations (Manually Configured)](#production-recommendations-manually-configured)
- [Backup Schedule](#backup-schedule)
- [Optional Variables](#optional-variables)
- [Outputs](#outputs)
- [FAQ](#faq)
- [License](#license)
<!-- END_TOC -->

## Module Commitment

MongoDB formally supports this module, including bug fixes, security patches, and backward-compatible enhancements. The v1 release carries a two-year stability commitment: no breaking changes through October 2028 (at the earliest).

The module tracks MongoDB Atlas provider releases and adopts each new provider major after a stabilization period following general availability. Before adopting, we test the new provider major against the latest supported minor version of the module. Adopting a provider major does not rename or remove module variables or change defaults. You can move to a new provider major on your current module minor version without changing your configuration.

**Note:** This module defaults to `default_feature_set = "RECOMMENDED"`. In `RECOMMENDED` mode, future module features that include defaults and require no additional input are automatically activated when you upgrade the module version. Set `default_feature_set = "STANDARD"` to opt out: new features are never automatically activated, and minor version upgrades do not introduce plan changes. See [default_feature_set](#default_feature_set) for details.

## Getting Started

This section guides you through the basic steps to set up Terraform and run this module to create a new [development cluster](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster) as a practical example.

### Pre Requirements

**NOTE**: If you are familiar with Terraform and already have a project configured in MongoDB Atlas, go to [Create a New Cluster](#create-a-new-cluster)

Perform the following steps to download and configure the tools required to create a new MongoDB Atlas development cluster:

1. Install [Terraform](https://developer.hashicorp.com/terraform/install).

2. [Sign in](https://account.mongodb.com/account/login) or [create](https://account.mongodb.com/account/register) your MongoDB Atlas Account.

3. Configure your [authentication](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs#authentication) method.

   **NOTE**: Service Accounts (SA) is the preferred authentication method. See [Grant Programatic Access to an Organization](https://www.mongodb.com/docs/atlas/configure-api-access/#grant-programmatic-access-to-an-organization) in the MongoDB Atlas documentation for detailed instructions on configuring SA access to your project.

4. Use an existing [MongoDB Atlas Project](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs/resources/project) or [create a new Atlas Project](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster/README.md/#optionally-create-a-new-atlas-project-resource).

### Create a New Cluster

Perform the following steps to create a new cluster using the cluster module:

1. Create your Terraform configuration files.
   Ensure your files contain the code provided in this repository:

   - [main.tf](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster/README.md/#code-snippet)
   - [variables.tf](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster/variables.tf)
   - [versions.tf](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster/versions.tf)

2. Initialize Terraform.

   ```sh
   terraform init # download the required providers and create a `terraform.lock.hcl` file.
   ```

3. Configure your authentication environment variables.

   ```sh
   export MONGODB_ATLAS_CLIENT_ID="your-client-id-goes-here"
   export MONGODB_ATLAS_CLIENT_SECRET="your-client-secret-goes-here"
   ```

4. Preview your configuration to ensure it works correctly.

   ```sh
   terraform plan
   ```

5. Create your new cluster.

   ```sh
   terraform apply
   ```

   Terraform creates the new cluster in your MongoDB Atlas infrastructure.

### Clean up your configuration

Run `terraform destroy` to undo all changes that Terraform did on your infrastructure.

<!-- BEGIN_TABLES -->
<!-- @generated
WARNING: This section is auto-generated. Do not edit directly.
Changes will be overwritten when documentation is regenerated.
Run 'just gen-readme' to regenerate. -->
## Getting Started Examples

Cluster Type | Environment | Name
--- | --- | ---
REPLICASET | Development | [Development Cluster](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/08_development_cluster)
SHARDED | Production | [Production Cluster with Auto Scaling](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/01_production_cluster_with_auto_scaling)
SHARDED | Production | [Production Cluster with Manual Scaling](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/02_production_cluster_with_manual_scaling)

## Examples

Cluster Type | Name
--- | ---
SHARDED | [Cluster with Analytics Nodes](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/03_cluster_with_analytics_nodes)
REPLICASET | [Cluster with Multi Regions Local (US_EAST_1 + US_EAST_2)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/04_cluster_with_multi_regions_local)
SHARDED | [Cluster with Multi Regions Global (US+EU)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/05_cluster_with_multi_regions_global)
GEOSHARDED | [Cluster with Multi Zones (GEOSHARDED)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/06_cluster_with_multi_zones)
SHARDED | [Cluster with Multi Clouds (AWS+AZURE)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/07_cluster_with_multi_clouds)
SHARDED | [Cluster using the `replication_specs` to define Cluster Topology](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/09_cluster_using_replication_specs)
GEOSHARDED | [Cluster with Multi Zone and each zone with multiple shards (Advanced)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/10_cluster_with_multi_zone_multi_shards)
Multiple | [Demonstrate how to create a module "on-top" of the module with a simplified interface (cluster_size=S/M/L)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/11_module_wrapper_cluster_size)
SHARDED | [Cluster with uniform SHARDED topology using `shard_count`](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/12_cluster_uniform_sharded_topology)
SHARDED | [Cluster with Scheduled Backups (retention override, cross-region copy, skip destroy on delete)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/14_cluster_with_backup_schedule)
REPLICASET | [Restore a Cluster from a Backup Snapshot (`cloud_backup_snapshot_restore_job`, automated + point-in-time)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/15_restore_snapshot_to_cluster)
SHARDED | [Cluster with Multi-Region Copy Snapshots (count-based copies, last N per region)](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/examples/16_cluster_with_last_n_copies)

<!-- END_TABLES -->

## Cluster Topology Configuration

**For a comprehensive guide on cluster topology configuration, see [Cluster Topology Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/cluster_topology.md), which includes detailed explanations, examples, and migration instructions.**

This module offers two mutually exclusive ways to configure cluster topology:

- [Option 1 - `regions` Variables](#cluster-topology-option-1---regions-variables)
- [Option 2 - `replication_specs` Variables](#cluster-topology-option-2---replication_specs-variables)

**Multi-shard note:** clusters with more than one shard have known topology-change limitations shared with the underlying provider resource. See [Does the module have cluster topology change limitations?](#does-the-module-have-cluster-topology-change-limitations) in the FAQ for details.

<!-- BEGIN_TF_DOCS -->
<!-- @generated
WARNING: This section is auto-generated by terraform-docs. Do not edit directly.
Changes will be overwritten when documentation is regenerated.
Run 'just docs' to regenerate.
-->
## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](https://developer.hashicorp.com/terraform/install) (>= 1.10)

- <a name="requirement_mongodbatlas"></a> [mongodbatlas](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs) (~> 2.18)

## Providers

The following providers are used by this module:

- <a name="provider_mongodbatlas"></a> [mongodbatlas](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs) (~> 2.18)

## Resources

The following resources are used by this module:

- [mongodbatlas_advanced_cluster.this](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs/resources/advanced_cluster) (resource)
- [mongodbatlas_advanced_clusters.this](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs/data-sources/advanced_clusters) (data source)

**NOTE**: The `data.mongodbatlas_advanced_clusters` is used by auto-scaled clusters to avoid unexpected plan changes when `instance_size` have updated.

<!-- BEGIN_TF_INPUTS_RAW -->
<!-- @generated
WARNING: This grouped inputs section is auto-generated. Do not edit directly.
Changes will be overwritten when documentation is regenerated.
Run 'just docs' to regenerate.
-->
## Required Variables

### project_id

Unique 24-hexadecimal digit string that identifies your project, for example `664619d870c247237f4b86a6`. It is found listing projects in the Admin API or selecting a project in the UI and copying the path in the URL.

**NOTE**: Groups and projects are synonymous terms. Your group id is the same as your project id. For existing groups, your group/project id remains the same. The resource and corresponding endpoints use the term groups.

Type: `string`

### name

Human-readable label that identifies this cluster, for example: `my-product-cluster`.

Type: `string`

### cluster_type

Type of the cluster that you want to create. Valid values are `REPLICASET` / `SHARDED` / `GEOSHARDED`.

Type: `string`


## Cluster Topology Option 1 - `regions` Variables

This option is mutually exclusive with the `replication_specs` variable options and requires setting `replication_specs = []`.
See also [why two options?](#why-two-options-for-cluster-topology).

### regions

The simplest way to define your cluster topology:
- Set `name`, for example `US_EAST_1`, see all valid [region names](https://www.mongodb.com/docs/atlas/cloud-providers-regions/).
- Set `node_count`, `node_count_read_only`, `node_count_analytics` depending on your needs.
- Set `provider_name` (AWS/AZURE/GCP) or use the "root" level `provider_name` variable if all regions share the `provider_name`.
- For `cluster_type.REPLICASET`: omit `shard_name` and `zone_name`.
- For `cluster_type.SHARDED`: set `shard_name` on each region, or use the `shard_count` [variable](#shard_count); do not set `zone_name`. Regions with the same `shard_name` belong to the same shard.
- For `cluster_type.GEOSHARDED`: set `zone_name` on each region; optionally set `shard_name`. Regions with the same `zone_name` form one zone.
- See [auto_scaling](#auto-scaling) vs [manual scaling](#manual-scaling) below.

**NOTE**:
- List electable regions (`node_count`) first within each replica set, shard, or zone. Those get priority 7, 6, 5... in list order. Regions that only set `node_count_analytics` and/or `node_count_read_only` get priority 0. Atlas requires that, and priorities must be descending; the module fails plan if a non-electable region is listed before an electable one in the same group. See [regionConfigs.priority](https://www.mongodb.com/docs/api/doc/atlas-admin-api-v2/operation/operation-creategroupcluster#operation-creategroupcluster-body-application-vnd-atlas-2024-10-23-json-replicationspecs-regionconfigs-priority).
- `shard_name` is the shard grouping key. It must match `^[a-z0-9]{1,24}$` (lowercase alphanumeric; length 1 to 24). Do not set `shard_name` when `shard_count` is set.
- `shard_name` groups follow first appearance in `regions`. It is a module-only grouping key and is not sent to Atlas today.
- Regions in the same shard share one `shard_name`, but a given `shard_name` must map to a single shard: do not reuse the same `shard_name` in a different zone.

Type:

```hcl
list(object({
  name                    = string
  disk_iops               = optional(number)
  disk_size_gb            = optional(number)
  ebs_volume_type         = optional(string)
  instance_size           = optional(string)
  instance_size_analytics = optional(string)
  node_count              = optional(number)
  node_count_analytics    = optional(number)
  node_count_read_only    = optional(number)
  provider_name           = optional(string)
  shard_name              = optional(string)
  zone_name               = optional(string)
}))
```

### provider_name

AWS/AZURE/GCP. The value of this variable is set on the root level. It is contained inside of each `region`.

Type: `string`

Default: `null`

### shard_count

Number of shards for SHARDED clusters.

- When set, all shards share the same region topology (each shard gets the same regions list).
- Do NOT set `regions[*].shard_name` when `shard_count` is set (they are mutually exclusive).
- When unset, you must set `regions[*].shard_name` on every region to explicitly group regions into shards.

Type: `number`

Default: `null`


### Auto Scaling

#### auto_scaling

Auto scaling config for electable/read-only specs. Enabled by default with Architecture Center recommended defaults.

Type:

```hcl
object({
  compute_enabled            = optional(bool, true)
  compute_max_instance_size  = optional(string, "M200")
  compute_min_instance_size  = optional(string, "M10")
  compute_scale_down_enabled = optional(bool, true)
  disk_gb_enabled            = optional(bool, true)
})
```

Default:

```json
{
  "compute_enabled": true,
  "compute_max_instance_size": "M200",
  "compute_min_instance_size": "M10",
  "compute_scale_down_enabled": true,
  "disk_gb_enabled": true
}
```

#### auto_scaling_analytics

Auto scaling config for analytics specs.

When `auto_scaling_analytics` is `null` (default) and no manual `instance_size_analytics` is set, analytics nodes will inherit the auto-scaling configuration from the electable nodes (`auto_scaling`). This includes all settings: `compute_enabled`, `compute_max_instance_size`, `compute_min_instance_size`, `compute_scale_down_enabled`, and `disk_gb_enabled`.

When `auto_scaling_analytics` is explicitly set, it uses its own configuration. If `compute_scale_down_enabled` is not specified, it defaults to `true` (consistent with the electable nodes default behavior).

Type:

```hcl
object({
  compute_enabled            = optional(bool)
  compute_max_instance_size  = optional(string)
  compute_min_instance_size  = optional(string)
  compute_scale_down_enabled = optional(bool)
  disk_gb_enabled            = optional(bool)
})
```

Default: `null`


### Manual Scaling

#### instance_size

Default `instance_size` in electable/read-only specs. Only used when `auto_scaling.compute_enabled = false`. Defaults to `M10` if not specified.

Type: `string`

Default: `null`

#### instance_size_analytics

Default `instance_size` in analytics specs. Do **not** set if using `auto_scaling_analytics`.

Type: `string`

Default: `null`

#### disk_size_gb

Storage capacity of instance data volumes expressed in gigabytes. Increase this number to add capacity.

Consider the following

- This value must be equal for all shards and node types.
- This value is not configurable on M0/M2/M5 clusters.
- If you specify a disk size below the minimum (10 GB), this parameter defaults to the minimum disk size value.
- Storage charge calculations depend on whether you choose the default value or a custom value.
- The maximum value for disk storage cannot exceed 50 times the maximum RAM for the selected cluster. If you require more storage space, consider upgrading your cluster to a higher tier.

Type: `number`

Default: `null`

#### disk_iops

Target IOPS (Input/Output Operations Per Second) for the storage attached to each node. Applies to all regions that don't set `regions[*].disk_iops`.

Requires manual scaling: set `instance_size` and disable compute auto-scaling with `auto_scaling = { compute_enabled = false }`.

This module doesn't validate the value. Atlas supports `disk_iops` in the configurations below. For any other value, Atlas either rejects the request or uses a different value, and then the apply fails with `Provider produced inconsistent result after apply`.

##### AWS
- Gen1 instance sizes (`M30` or greater, not including `Mxx_NVME` tiers) with `ebs_volume_type = "PROVISIONED"`: within the allowable range for the selected volume size.
- Gen2 instance sizes (`M30_GEN_2` or greater) with `ebs_volume_type = "STANDARD"`: between 3000 and 80000.
- Gen2 instance sizes (`M30_GEN_2` or greater) with `ebs_volume_type = "HIGH_PERFORMANCE"`: within the allowable range for the selected volume size.

##### Azure
- `M40` or greater (not including `Mxx_NVME` tiers), in regions that support [Extended IOPS](https://www.mongodb.com/docs/atlas/customize-storage/#extend-iops-on-azure). The maximum depends on `instance_size` and `disk_size_gb`. Azure doesn't support Gen2 instance sizes.

##### GCP
- Gen2 instance sizes (`M30_GEN_2` or greater) only. The minimum is the greater of 3000 and three times `disk_size_gb`. The maximum is the lesser of 500 times `disk_size_gb` and the maximum IOPS for the instance size, up to 160000.

In a multi-cloud cluster, use `regions[*].disk_iops` instead: Atlas doesn't accept `disk_iops` for Azure regions in a multi-cloud cluster.

When not set, Atlas uses the cluster tier's standard IOPS value. Changing this value impacts cluster cost.

Type: `number`

Default: `null`

#### ebs_volume_type

Type of storage attached to the nodes in AWS regions. Applies to all AWS regions that don't set `regions[*].ebs_volume_type`. Azure and GCP regions don't use this value, and you can't set `regions[*].ebs_volume_type` for them.

Requires manual scaling: set `instance_size` and disable compute auto-scaling with `auto_scaling = { compute_enabled = false }`.

Valid values:

- `STANDARD`: gp3 storage. With Gen2 instance sizes, you can set IOPS independently of the storage size with `disk_iops`.
- `PROVISIONED`: io2 storage. IOPS must fall within the allowable range for the selected volume size. Only Gen1 instance sizes support this value.
- `HIGH_PERFORMANCE`: io2 storage. IOPS must fall within the allowable range for the selected volume size. Only Gen2 instance sizes support this value.

NVMe clusters require `PROVISIONED` or `HIGH_PERFORMANCE`.

Type: `string`

Default: `null`


## Cluster Topology Option 2 - `replication_specs` Variables

This option is mutually exclusive with the `regions` variable options and requires setting `regions = []`.
See also [why two options?](#why-two-options-for-cluster-topology).

### replication_specs

List of settings that configure your cluster regions. This array has one object per shard representing node configurations in each shard. For replica sets there is only one object representing node configurations.

Type:

```hcl
list(object({
  region_configs = list(object({
    analytics_auto_scaling = optional(object({
      compute_enabled            = optional(bool)
      compute_max_instance_size  = optional(string)
      compute_min_instance_size  = optional(string)
      compute_scale_down_enabled = optional(bool)
      disk_gb_enabled            = optional(bool)
    }))
    analytics_specs = optional(object({
      disk_iops       = optional(number)
      disk_size_gb    = optional(number)
      ebs_volume_type = optional(string)
      instance_size   = optional(string)
      node_count      = optional(number)
    }))
    auto_scaling = optional(object({
      compute_enabled            = optional(bool)
      compute_max_instance_size  = optional(string)
      compute_min_instance_size  = optional(string)
      compute_scale_down_enabled = optional(bool)
      disk_gb_enabled            = optional(bool)
    }))
    backing_provider_name = optional(string)
    electable_specs = optional(object({
      disk_iops       = optional(number)
      disk_size_gb    = optional(number)
      ebs_volume_type = optional(string)
      instance_size   = optional(string)
      node_count      = optional(number)
    }))
    priority      = number
    provider_name = string
    read_only_specs = optional(object({
      disk_iops       = optional(number)
      disk_size_gb    = optional(number)
      ebs_volume_type = optional(string)
      instance_size   = optional(string)
      node_count      = optional(number)
    }))
    region_name = string
  }))
  zone_name = optional(string)
}))
```

Default: `[]`


## Production Recommendations (Enabled By Default)

These recommendations are based on the [Atlas Architecture Center Documentation](https://www.mongodb.com/docs/atlas/architecture/current/hierarchy/#atlas-cluster-size-guide)

### default_feature_set

Controls which module features with default values are automatically enabled.

- **`RECOMMENDED`** (default): features that have module defaults and do not require additional customer input are automatically enabled. Upgrading the module version adopts new best practices without any configuration changes. Minor version upgrades may introduce plan changes (for example new recommended attribute defaults).
- **`STANDARD`**: features with module defaults are not automatically enabled. Only existing module defaults and Atlas defaults apply. Minor version upgrades do not introduce plan changes from new recommended defaults (provider changes or bug fixes can still affect plans).

Type: `string`

Default: `"RECOMMENDED"`

### advanced_configuration

Additional settings for an Atlas cluster.

Type:

```hcl
object({
  change_stream_options_pre_and_post_images_expire_after_seconds = optional(number)
  custom_openssl_cipher_config_tls12                             = optional(list(string))
  default_max_time_ms                                            = optional(number)
  default_write_concern                                          = optional(string, "majority")
  javascript_enabled                                             = optional(bool, false)
  minimum_enabled_tls_protocol                                   = optional(string)
  no_table_scan                                                  = optional(bool)
  oplog_min_retention_hours                                      = optional(number)
  oplog_size_mb                                                  = optional(number)
  sample_refresh_interval_bi_connector                           = optional(number)
  sample_size_bi_connector                                       = optional(number)
  tls_cipher_config_mode                                         = optional(string)
  transaction_lifetime_limit_seconds                             = optional(number)
})
```

Default:

```json
{
  "default_write_concern": "majority",
  "javascript_enabled": false
}
```

### backup_enabled

Recommended for production clusters. Flag that indicates whether the cluster can perform backups. If set to `true`, the cluster can perform backups; if set to `false`, the cluster doesn't use backups. You must set this value to `true` for NVMe clusters. Backup uses [Cloud Backups](https://docs.atlas.mongodb.com/backup/cloud-backup/overview/) for dedicated clusters and [Shared Cluster Backups](https://docs.atlas.mongodb.com/backup/shared-tier/overview/) for tenant clusters.

Type: `bool`

Default: `true`

### pit_enabled

Flag for continuous cloud backups. Defaults to `backup_enabled` value when null. Set true/false to override.

Type: `bool`

Default: `null`

### retain_backups_enabled

Recommended for production clusters. Flag that indicates whether to retain backup snapshots for the deleted dedicated cluster.

Type: `bool`

Default: `true`


## Production Recommendations (Manually Configured)

These recommendations are based on the [Atlas Architecture Center Documentation](https://www.mongodb.com/docs/atlas/architecture/current/hierarchy/#atlas-cluster-size-guide)

### encryption_at_rest_provider

Cloud service provider that manages your customer keys to provide an additional layer of encryption at rest for the cluster. To enable customer key management for encryption at rest, the cluster **replication_specs[n].region_configs[m].{type}_specs.instance_size** setting must be `M10` or higher.

Type: `string`

Default: `null`

### redact_client_log_data

Enable or disable log redaction.

This setting configures the `mongod` or `mongos` to redact any document field contents from a message accompanying a given log event before logging. This prevents the program from writing potentially sensitive data stored on the database to the diagnostic log. Metadata such as error or operation codes, line numbers, and source file names are still visible in the logs.

Use `redact_client_log_data` in conjunction with Encryption at Rest and TLS/SSL (Transport Encryption) to assist compliance with regulatory requirements.

*Note*: Changing this setting on a cluster will trigger a rolling restart as soon as the cluster is updated.

Type: `bool`

Default: `true`

### tags

Map that contains key-value pairs between 1 to 255 characters in length for tagging and categorizing the cluster.
We recommend setting the following values when used:
- Department
- Team name
- Application name
- Environment
- Version
- Email contact
- Criticality

These values can be used for:
- Billing.
- Data classification.
- Regional compliance requirements for audit and governance purposes.

Type: `map(string)`

Default: `null`

### termination_protection_enabled

Recommended for production clusters. Flag that indicates whether termination protection is enabled on the cluster. If set to `true`, MongoDB Cloud does not delete the cluster; if set to `false`, MongoDB Cloud deletes the cluster.

Type: `bool`

Default: `null`


## Backup Schedule

Configures the `mongodbatlas_cloud_backup_schedule` resource managed internally by this module. When
`backup_enabled = false`: `backup_mode` and `backup_schedule_skip_destroy` are ignored (no
effect, no error); `backup_copy_region`, `backup_retention`, and `backup_export` return a
validation error if set.

**For a comprehensive guide on backup configuration, see [Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md), which
includes schedule defaults, PIT recommendations, deletion behavior, and cross-region/export examples.**

### backup_mode

Schedule mode for backup. Controls whether and how the module manages the `cloud_backup_schedule` resource.
`backup_enabled` is a separate cluster-level flag; `backup_mode` is ignored when `backup_enabled = false`.
- `ON_DEMAND`: schedule resource created but all frequency policies removed (PIT + manual snapshots only)
- `SCHEDULED`: module-managed frequency policies (`hourly`/`daily`/`weekly`/`monthly`/`yearly`)
- `UNMANAGED`: module does not create the schedule resource. Consumer manages `cloud_backup_schedule`
  externally using a standalone resource. `backup_copy_region`, `backup_retention`, and `backup_export` must
  be left at their defaults; `backup_schedule_skip_destroy` is still allowed.

Migrating to `UNMANAGED` with `backup_schedule_skip_destroy = true` requires two applies: set it to `true`
first while `backup_mode` is still `SCHEDULED`/`ON_DEMAND`, then switch to `UNMANAGED` in a second apply.
Setting both in the same apply does not skip the delete. See the [Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md)
for the full deletion-workflow writeup.

Type: `string`

Default: `"SCHEDULED"`

### backup_copy_region

Cross-region snapshot copy settings (multi-region snapshot distribution). When set, the module creates one
`copy_settings` entry per target to replicate scheduled and on-demand snapshots to secondary regions. When left
unset, the common default, the module creates no copies; `backup_copy_region = {}` derives one target.

Choose the targets with exactly one of the following (they are mutually exclusive):
- `region_count`: derive that many targets from the highest-priority secondary regions in `var.regions`, in
  `regions` order. Defaults to `1` when unset. Rejected when it exceeds the number of available secondary
  regions. Set `0` to remove every copy target while keeping `copy_policy_items_enabled = true`: Atlas enables
  that flag one-way per cluster and rejects disabling it, so this is the only supported way to stop cross-region
  copying once a cluster has enabled copy policy items (removing `backup_copy_region` outright fails). See the
  [Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md#cross-region-copy).
- `regions`: name the targets explicitly as an ordered list of secondary region names. Each entry must be a
  secondary region in `var.regions` (never the primary), with no duplicates. On multi-cloud clusters, matching
  is by region name (first row wins), so a name the primary shares with another provider cannot be named here;
  see the [Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md#cross-region-copy) limitations.
- `region`: pin one Atlas region name.

When none of the three is set (`backup_copy_region = {}`), the module auto-derives one secondary region from
`var.regions`, which is the highest-priority region after the primary, so the copy target stays valid across regional
failovers without a config change. Requires at least 2 regions in `var.regions`; fails validation otherwise.

Each target uses exactly one copy mechanism:
- `copy_policy_items` (the default) are derived from `backup_retention`, using each frequency's
  `copy_retention_value`.
- `last_number_of_snapshots` (1-500) switches every target to count-based copies, keeping the last N copies
  with the retention of the source snapshot. It is mutually exclusive with `backup_retention[*].copy_retention_value`.

Other fields:
- `cloud_provider`: override for multi-cloud clusters. Defaults to the provider Atlas derives from the target
  region, or left for the provider to infer if it can't be resolved. One value applies to every target.
- `should_copy_oplogs`: copy oplogs for point-in-time restore from the copy region. Defaults to `true` if PIT
  is enabled, or `false` if PIT is disabled. One value applies to every target.
- `update_copy_snapshots`: apply retention changes for updated copy policy items to snapshot copies Atlas took
  previously.
- `delete_copy_snapshots`: delete snapshot copies when their associated copy policy item is removed.

See the [Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md#cross-region-copy) for the one-way `copy_policy_items_enabled`
switch, the retention ceiling, and the limitations (no per-target copy settings, no per-zone copy targets).

Type:

```hcl
object({
  region                   = optional(string)
  regions                  = optional(list(string))
  region_count             = optional(number)
  cloud_provider           = optional(string)
  should_copy_oplogs       = optional(bool)
  last_number_of_snapshots = optional(number)
  update_copy_snapshots    = optional(bool)
  delete_copy_snapshots    = optional(bool)
})
```

Default: `null`

### backup_schedule_skip_destroy

Maps directly to the provider's `skip_destroy` on the `cloud_backup_schedule` resource.
- `false` (default): removes all backup schedule policies on destroy
- `true`: no-op on destroy, resource removed from Terraform state only. Use when a Backup Compliance
  Policy is enabled. See `backup_mode`'s description for the `UNMANAGED` migration note.

Type: `bool`

Default: `false`

### backup_retention

Retention overrides for the backup schedule. Each frequency (`hourly`/`daily`/`weekly`/`monthly`/`yearly`) is
optional. When provided, `retention_value` is required; `frequency_interval`/`retention_unit` fall back to
the Atlas UI default for that frequency if omitted. When omitted:

- If `skip_default_retentions=false` (the default), Atlas uses the following UI defaults for that frequency:
  - `hourly`: `frequency_interval=6`, `retention_unit="days"`, `retention_value=7`
  - `daily`: `retention_unit="days"`, `retention_value=7`
  - `weekly`: `frequency_interval=6`, `retention_unit="weeks"`, `retention_value=4`
  - `monthly`: `frequency_interval=40`, `retention_unit="months"`, `retention_value=12`
  - `yearly`: `frequency_interval=12`, `retention_unit="years"`, `retention_value=1`
- If `skip_default_retentions=true`, the frequency is not created at all.

`reference_hour_of_day`/`reference_minute_of_hour` control the UTC snapshot window (default: 18:00 UTC per
Atlas's default backup policy when left unset). `restore_window_days` controls the PIT restore window.

Each frequency block also accepts `copy_retention_value` (a number of days), the retention of the copy policy
item the module derives for that frequency when `backup_copy_region` is set:

- unset (`null`, the default): copy at the source frequency's retention.
- `0`: do not create a copy policy item for the frequency.
- positive: copy with that many days of retention, which must not exceed the source frequency's retention.

It is mutually exclusive with `backup_copy_region.last_number_of_snapshots`. See the
[Backup Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/backup_guide.md#cross-region-copy) for the copy retention and count-based copy details.

`ondemand` is accepted for shape-compatibility with the project module's future `backup_compliance_policy.retention`
but has no corresponding field on `cloud_backup_schedule`. It is ignored by this module.

Frequency fields (`hourly`/`daily`/`weekly`/`monthly`/`yearly`) are rejected (validation error) when
`backup_mode = "ON_DEMAND"`; `restore_window_days` and `ondemand` remain valid there. The whole variable is
rejected when `backup_mode = "UNMANAGED"` or `backup_enabled = false`.

Atlas requires an `hourly` policy item for Continuous Cloud Backup: when `backup_mode = "SCHEDULED"` and
point-in-time restore is effectively enabled (`pit_enabled` defaults to `backup_enabled`), omitting `hourly`
via `skip_default_retentions = true` is rejected (validation error) rather than failing at apply.

Type:

```hcl
object({
  skip_default_retentions  = optional(bool, false)
  restore_window_days      = optional(number)
  reference_hour_of_day    = optional(number)
  reference_minute_of_hour = optional(number)
  ondemand = optional(object({
    retention_unit  = optional(string, "days")
    retention_value = number
  }))
  hourly = optional(object({
    frequency_interval   = optional(number)
    retention_unit       = optional(string, "days")
    retention_value      = number
    copy_retention_value = optional(number)
  }))
  daily = optional(object({
    retention_unit       = optional(string, "days")
    retention_value      = number
    copy_retention_value = optional(number)
  }))
  weekly = optional(object({
    frequency_interval   = optional(number)
    retention_unit       = optional(string, "weeks")
    retention_value      = number
    copy_retention_value = optional(number)
  }))
  monthly = optional(object({
    frequency_interval   = optional(number)
    retention_unit       = optional(string, "months")
    retention_value      = number
    copy_retention_value = optional(number)
  }))
  yearly = optional(object({
    frequency_interval   = optional(number)
    retention_unit       = optional(string, "years")
    retention_value      = number
    copy_retention_value = optional(number)
  }))
})
```

Default: `null`

### backup_export

Export snapshots to a cloud storage bucket. The bucket resource is managed by the CSP module
(aws/azure/gcp backup_export submodules). Setting this hardcodes `auto_export_enabled = true` on the
schedule; there is no independent toggle.

Valid with `backup_mode = "ON_DEMAND"` (exports whatever snapshots exist). Rejected (validation error) when
set together with `backup_mode = "UNMANAGED"` or `backup_enabled = false`.

Type:

```hcl
object({
  export_bucket_id = string
  frequency_type   = string
})
```

Default: `null`


## Optional Variables

### accept_data_risks_and_force_replica_set_reconfig

If reconfiguration is necessary to regain a primary due to a regional outage, submit this field alongside your topology reconfiguration to request a new regional outage resistant topology.

Forced reconfigurations during an outage of the majority of electable nodes carry a risk of data loss if replicated writes (even majority committed writes) have not been replicated to the new primary node. See [Replication](https://www.mongodb.com/docs/manual/replication/) in the MongoDB Atlas documentation for more information. To proceed with an operation which carries that risk, set `accept_data_risks_and_force_replica_set_reconfig` to the current date.

Type: `string`

Default: `null`

### bi_connector_config

Setting needed to configure the MongoDB Connector for Business Intelligence for this cluster.

Type:

```hcl
object({
  enabled         = optional(bool)
  read_preference = optional(string)
})
```

Default: `null`

### config_server_management_mode

Config Server Management Mode for creating or updating a sharded cluster.

Defaults to `ATLAS_MANAGED` so Atlas may switch the cluster's config server type without Terraform plan churn.
Set `FIXED_TO_DEDICATED` only when you need a dedicated config server escape hatch.
Set `null` to leave the attribute unset and keep the pre-v0.4.0 behavior.
Only applies to `SHARDED` / `GEOSHARDED` clusters; ignored for `REPLICASET`.

Type: `string`

Default: `"ATLAS_MANAGED"`

### delete_on_create_timeout

Flag that indicates whether to delete the cluster if the cluster creation times out. When null, the provider defaults to true.

Type: `bool`

Default: `null`

### global_cluster_self_managed_sharding

Set this field to configure the Sharding Management Mode when creating a new Global Cluster.

When set to false, the management mode is set to Atlas-Managed Sharding. This mode fully manages the sharding of your Global Cluster and is built to provide a seamless deployment experience.

When set to true, the management mode is set to Self-Managed Sharding. This mode leaves the management of shards in your hands and is built to provide an advanced and flexible deployment experience.

*Important*: This setting cannot be changed once the cluster is deployed.

Type: `bool`

Default: `null`

### mongo_db_major_version

MongoDB major version of the cluster.

On creation: Choose from the available versions of MongoDB, or leave unspecified for the current recommended default in the MongoDB Cloud platform. The recommended version is a recent Long Term Support version. The default is not guaranteed to be the most recently released version throughout the entire release cycle. For versions available in a specific project, see the linked documentation or use the API endpoint for [project LTS versions endpoint](#tag/Projects/operation/getProjectLTSVersions).

 On update: Increase version only by one major version at a time. If the cluster is pinned to a MongoDB feature compatibility version exactly one major version below the current MongoDB version, you can downgrade to the previous MongoDB major version.

Type: `string`

Default: `null`

### paused

Flag that indicates whether the cluster is paused.

Type: `bool`

Default: `null`

### pinned_fcv

Pins the Feature Compatibility Version (FCV) to the current MongoDB version with a provided expiration date. To unpin the FCV, the `pinned_fcv` attribute must be removed. This operation can take several minutes as the request processes through the MongoDB data plane. Once FCV is unpinned it will not be possible to downgrade the `mongo_db_major_version`. We recommend updating to `pinned_fcv` in isolation from other cluster changes. If a plan contains multiple changes, the FCV change will be applied first. If FCV is unpinned past the expiration date the `pinned_fcv` attribute must be removed. See the following [knowledge hub article](https://kb.corp.mongodb.com/article/000021785/) and the [FCV documentation](https://www.mongodb.com/docs/atlas/tutorial/major-version-change/#manage-feature-compatibility--fcv--during-upgrades) for more details.

Type:

```hcl
object({
  expiration_date = string
})
```

Default: `null`

### replica_set_scaling_strategy

Set this field to configure the replica set scaling mode for your cluster.

By default, Atlas scales under `WORKLOAD_TYPE`. This mode allows Atlas to scale your analytics nodes in parallel to your operational nodes.

When configured as `SEQUENTIAL`, Atlas scales all nodes sequentially. This mode is intended for steady-state workloads and applications performing latency-sensitive secondary reads.

Type: `string`

Default: `null`

### root_cert_type

Root Certificate Authority that MongoDB Cloud cluster uses. MongoDB Cloud supports Internet Security Research Group.

Type: `string`

Default: `null`

### timeouts

Timeouts for `create`, `update`, and `delete` operations.

Type:

```hcl
object({
  create = optional(string)
  delete = optional(string)
  update = optional(string)
})
```

Default: `null`

### version_release_system

Method by which the cluster maintains the MongoDB versions. If value is `CONTINUOUS`, you must not specify `mongo_db_major_version`.

Type: `string`

Default: `null`

<!-- END_TF_INPUTS_RAW -->

## Outputs

The following outputs are exported:

### <a name="output_cluster_id"></a> [cluster\_id](#output\_cluster\_id)

Description: Unique 24-hexadecimal digit string that identifies the cluster.

### <a name="output_cluster_name"></a> [cluster\_name](#output\_cluster\_name)

Description: MongoDB Atlas cluster name.

### <a name="output_config_server_type"></a> [config\_server\_type](#output\_config\_server\_type)

Description: Describes a sharded cluster's config server type.

### <a name="output_connection_strings"></a> [connection\_strings](#output\_connection\_strings)

Description: Collection of Uniform Resource Locators that point to the MongoDB database.

### <a name="output_create_date"></a> [create\_date](#output\_create\_date)

Description: Date and time when MongoDB Cloud created this cluster. This parameter expresses its value in ISO 8601 format in UTC.

### <a name="output_mongo_db_version"></a> [mongo\_db\_version](#output\_mongo\_db\_version)

Description: Version of MongoDB that the cluster runs.

### <a name="output_state_name"></a> [state\_name](#output\_state\_name)

Description: Human-readable label that indicates the current operating condition of this cluster.
<!-- END_TF_DOCS -->

## FAQ

### Where can I find what changed in each release?

See [CHANGELOG.md](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/CHANGELOG.md) in this repository. It lists user-facing changes, including breaking changes and migration notes, per release.

### Why two options for Cluster Topology?

The module provides two approaches to accommodate different user needs and migration paths:

**Simplified Configuration (`regions`):**

- Recommended for new deployments and most use cases
- Offers a flat, intuitive schema that's easier to understand and maintain
- Automatically generates the complex `replication_specs` structure
- Supports auto-scaling with managed instance size properties
- Includes helpful abstractions like `shard_count` for uniform topologies

**Direct Configuration (`replication_specs`):**

- Useful for advanced configurations not yet abstracted by simplified variables
- Provides full control using the native provider schema
- Easier migration path from existing `mongodbatlas_advanced_cluster` resources
- Ideal for users already familiar with the resource structure

📖 **For detailed guidance on when to use each approach, see the [Cluster Topology Guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/cluster_topology.md)**

### Why does this module require Terraform 1.10+?

This module requires Terraform 1.10+ to remain aligned with the [MongoDB Atlas Provider compatibility matrix](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs#hashicorp-terraform-version-compatibility-matrix). While cross-variable validation references establish a technical minimum of Terraform 1.9, the provider support policy raises the module's supported minimum to Terraform 1.10.

See [Terraform Version Requirements](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/terraform_version_requirements.md) for detailed explanation.

### Does the module have cluster topology change limitations?

Yes, for clusters with more than one shard. The module builds one `replication_specs` entry per shard and, when using the simplified `regions` approach with auto-scaling, correlates each shard between the current configuration and the previous cluster state by list position -- the same mechanism, and the same limitation, as the provider's own `replication_specs` handling. Adding, removing, or reordering shards can associate a configuration or a persisted auto-scaled instance size with a different shard than intended.

This does not apply to dedicated clusters with exactly one shard, including replica set clusters and sharded or geosharded clusters with a single shard.

See [Multi-shard clusters and topology changes](https://registry.terraform.io/providers/mongodb/mongodbatlas/latest/docs/resources/advanced_cluster#multi-shard-clusters-and-topology-changes) in the provider documentation for current guidance. For significant production topology changes, contact [MongoDB Support](https://www.mongodb.com/docs/atlas/support/#request-support).

### What is the `provider_meta "mongodbatlas"` doing?

- This block allows us to track the usage of this module by updating the User-Agent of requests to Atlas, for example:
  - `User-Agent: terraform-provider-mongodbatlas/2.12.0 Terraform/1.13.1 module_name/cluster module_version/0.1.0`
- Note: We **do not** send any configuration-specific values, only these values to help us track feature adoption.
- You can use `export TF_LOG=debug` to see the API requests with headers and their responses.

### How do I upgrade to v0.4.0?

See the [v0.3.x to v0.4.0 upgrade guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/v0.4.0-upgrade-guide.md) for migration instructions, including the TLS minimum protocol default under `RECOMMENDED` and zero-diff options.

### How do I upgrade to v1.0.0?

See the [v0.4.x to v1.0.0 upgrade guide](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/docs/v1.0.0-upgrade-guide.md) for migration instructions, including the removal of `regions[*].shard_number` in favor of `regions[*].shard_name`.

## License

See [LICENSE](https://github.com/terraform-mongodbatlas-modules/terraform-mongodbatlas-cluster/blob/v1.1.0/LICENSE) for full details.
