# Terraform AWS S3 Bucket Module

A Terraform module for creating and managing multiple AWS S3 buckets with best practices including versioning, encryption, and flexible tagging.

## Features

- ✅ **Multiple S3 Buckets**: Create multiple S3 buckets from a single configuration
- 🔒 **Encryption**: AES256 server-side encryption enabled by default
- 📦 **Versioning**: Bucket versioning enabled for all buckets
- 🏷️ **Flexible Tagging**: Support for global and per-bucket tags
- 🌍 **Multi-Environment**: Designed for dev/staging/production deployments
- 📝 **Terraform State Backend**: Includes S3 backend configuration

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.9
- AWS CLI configured with appropriate credentials
- AWS account with permissions to create S3 buckets

## Usage

### Basic Example

```hcl
module "s3_buckets" {
  source = "github.com/cleverson-ingenimax/terraform-s3-template"

  region      = "us-east-1"
  environment = "production"

  buckets = {
    app_data = {
      bucket_name = "myapp-data"
      tags = {
        Purpose = "Application Data"
      }
    }
    logs = {
      bucket_name = "myapp-logs"
      tags = {
        Purpose = "Application Logs"
      }
    }
  }

  tags = {
    ManagedBy   = "Terraform"
    Project     = "MyApplication"
    Environment = "production"
  }
}
```

### Using terraform.tfvars

Create a `terraform.tfvars` file:

```hcl
region      = "us-east-1"
environment = "production"

buckets = {
  frontend_assets = {
    bucket_name = "mycompany-frontend"
    tags = {
      Purpose = "Static Website Assets"
      Team    = "Frontend"
    }
  }
  backend_data = {
    bucket_name = "mycompany-backend"
    tags = {
      Purpose = "Backend Data Storage"
      Team    = "Backend"
    }
  }
}

tags = {
  ManagedBy = "Terraform"
  Project   = "MyCompany"
  Owner     = "Platform Team"
}
```

Then run:

```bash
terraform init
terraform plan
terraform apply
```

## Input Variables

| Variable | Type | Default | Description |
|----------|------|---------|-------------|
| `region` | `string` | `"us-east-1"` | AWS region for deploying the resources |
| `environment` | `string` | `"preview"` | Environment name (e.g., development, staging, production) |
| `buckets` | `map(object)` | Required | Map of S3 bucket configurations with bucket_name and tags |
| `tags` | `map(string)` | `{ Environment = "preview" }` | Default tags applied to all resources |

### Buckets Variable Structure

```hcl
buckets = {
  bucket_key = {
    bucket_name = "string"  # Base name for the bucket
    tags        = {         # Specific tags for this bucket
      key = "value"
    }
  }
}
```

## Outputs

| Output | Description |
|--------|-------------|
| `bucket_ids` | Map of all created S3 bucket IDs |
| `bucket_arns` | Map of all created S3 bucket ARNs |

## Bucket Naming Convention

Buckets are automatically named using the pattern:
```
{bucket_name}-{environment}-bucket
```

Example: `myapp-data-production-bucket`

## Backend Configuration

This module includes an S3 backend configuration for storing Terraform state. Update the backend configuration in `main.tf` or use partial configuration:

```bash
terraform init \
  -backend-config="bucket=my-terraform-state-bucket" \
  -backend-config="key=my-project/terraform.tfstate" \
  -backend-config="region=us-east-1"
```

## Security Features

- **Encryption**: All buckets use AES256 server-side encryption by default
- **Versioning**: Versioning is enabled on all buckets to protect against accidental deletion
- **IAM**: Configure bucket policies and IAM roles separately as needed

## Examples

### Development Environment

```hcl
region      = "us-east-1"
environment = "development"

buckets = {
  dev_data = {
    bucket_name = "myapp-dev-data"
    tags = {
      Purpose = "Development Data"
    }
  }
}
```

### Production Environment with Multiple Buckets

```hcl
region      = "us-east-1"
environment = "production"

buckets = {
  user_uploads = {
    bucket_name = "myapp-uploads"
    tags = {
      Purpose     = "User Uploads"
      Compliance  = "GDPR"
    }
  }
  application_logs = {
    bucket_name = "myapp-logs"
    tags = {
      Purpose    = "Application Logs"
      Retention  = "90-days"
    }
  }
  backup = {
    bucket_name = "myapp-backup"
    tags = {
      Purpose    = "Database Backups"
      Retention  = "30-days"
    }
  }
}

tags = {
  ManagedBy   = "Terraform"
  Environment = "production"
  CostCenter  = "Engineering"
}
```

## Module Dependencies

This module uses the official [terraform-aws-modules/s3-bucket/aws](https://registry.terraform.io/modules/terraform-aws-modules/s3-bucket/aws/latest) module for S3 bucket creation.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.9 |
| aws | >= 5.70 |

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License - See LICENSE file for details

## Support

For issues and questions:
- Open an issue in the GitHub repository
- Contact the maintainers

## Roadmap

- [ ] Add support for S3 bucket lifecycle policies
- [ ] Add support for S3 bucket replication
- [ ] Add support for S3 bucket notifications
- [ ] Add terraform.tfvars.example file
- [ ] Add automated testing with Terratest

---

**Generated with ❤️ by the Platform Engineering Team**
