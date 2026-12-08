
# AWS GLOBAL

aws_region   = "us-east-1"
project_name = "autodeploy"
environment  = "prod"


# VPC

vpc_cidr = "10.0.0.0/16"

azs = [
  "us-east-1a",
  "us-east-1b",
  "us-east-1c"
]

public_subnet_cidrs = [
  "10.0.0.0/24",
  "10.0.1.0/24",
  "10.0.2.0/24"
]

private_subnet_cidrs = [
  "10.0.16.0/20",
  "10.0.32.0/20",
  "10.0.48.0/20"
]


# EKS 

cluster_name        = "autodeploy-cluster"
cluster_version     = "1.35"
authentication_mode = "API_AND_CONFIG_MAP"

max_unavailable = 1

node_groups = {
  devyopsy = {
    instance_types = ["t3.small"]

    desired_size = 5
    min_size     = 2
    max_size     = 5

    labels = {
      workload = "devyopsy"
      zone     = "general-a"
    }

    taints = []
  }

  apps = {
    instance_types = ["t3.small"]

    desired_size = 1
    min_size     = 1
    max_size     = 2

    labels = {
      workload = "apps"
      zone     = "general-b"
    }

    taints = []
  }

  sonarqube = {
    instance_types = ["c7i-flex.large"]

    desired_size = 1
    min_size     = 1
    max_size     = 1

    labels = {
      workload = "sonarqube"
    }

    taints = [
      {
        key    = "dedicated"
        value  = "sonarqube"
        effect = "NO_SCHEDULE"
      }
    ]
  }

  build = {
    instance_types = ["c7i-flex.large"]

    desired_size = 1
    min_size     = 1
    max_size     = 1

    labels = {
      workload = "build"
    }

    taints = [
      {
        key    = "dedicated"
        value  = "build"
        effect = "NO_SCHEDULE"
      }
    ]
  }
}
# IAM

iam_roles = {

  eks-role = {
    name    = "autodeploy-eks-cluster-role"
    actions = ["sts:AssumeRole"]
    service = "eks.amazonaws.com"
  }

  ng-role = {
    name    = "autodeploy-eks-node-role"
    actions = ["sts:AssumeRole"]
    service = "ec2.amazonaws.com"
  }
}

role_attachments = {

  cluster-policy = {
    role_key   = "eks-role"
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  }

  worker-node-policy = {
    role_key   = "ng-role"
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  }

  ecr-pull-policy = {
    role_key   = "ng-role"
    policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly"
  }

  cni-policy = {
    role_key   = "ng-role"
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  }

  ebs-csi-policy = {
    role_key   = "ng-role"
    policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
  }
}

# SECRETS MANAGER

secrets = {
  internal = {
    description = "Shared database credentials and internal service tokens"
  }

  auth = {
    description = "Authentication keys and JWT signing keys"
  }

  deploy = {
    description = "Deployment service credentials and Gitea token"
  }

  jenkins = {
    description = "Jenkins credentials for build service"
  }

  sonarqube_postgresql = {
    description = "PostgreSQL credentials for SonarQube"
  }
}


# ACM

domain_name = "hussien.store"

subject_alternative_names = [
  "www.hussien.store"
]

eks_admin_principal_arns = [
  "arn:aws:iam::376432388940:user/hessien_adel"
]
