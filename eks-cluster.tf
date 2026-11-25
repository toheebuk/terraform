module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

   name = "my-app-eks-cluster" 
   kubernetes_version = "1.33"

   subnet_ids = module.my-app-vpc.private_subnets
   vpc_id = module.my-app-vpc.vpc_id

    endpoint_public_access = true
    enable_cluster_creator_admin_permissions = true
      
      addons = {
    coredns                = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy             = {}
    vpc-cni                = {
      before_compute = true
    }
  }
   eks_managed_node_groups = {
    development = {
      
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t2.small"]

      min_size     = 1
      max_size     = 3
      desired_size = 3
    }
  }
   
   tags = {
    enviroment = "development"
    application = "my-app"

   }
    }