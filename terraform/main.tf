# Esqueleto de IaC para o desafio da Loja Veloz
# Justificativa: Usar IaC garante que o ambiente seja reproduzível e versionado.

resource "aws_eks_cluster" "loja_veloz_cluster" {
  name     = var.cluster_name
  role_arn = "arn:aws:iam::123456789012:role/EKS-Role-Fake"

  vpc_config {
    subnet_ids = ["subnet-abcde012", "subnet-bcde012a"]
  }

  tags = {
    Environment = "Producao"
    Project     = "LojaVeloz"
  }
}