/* instanciando bucket S3 pra site static
1. Cria bucket S3
2. Configura como site estático (index.html / 404.html)
3. Desbloqueia acesso público
4. Ajusta propriedade dos objetos
5. Marca o bucket como leitura pública */


# definindo o provedor AWS 
provider "aws" {
    region = "us-east-1" 
}
#definindo o nome da bucket através da variavel
variable "bucket_name" {
    type = string
}
# instanciando bucket S3 - passando tipo de recurso 
resource "aws_s3_bucket" "static_site_bucket" {
    bucket = "static_site-${var.bucket_name}"
#configurações do site
    website {
        index_document = "index.html"
        error_document = "404.html"
    }
    
    tags = {
        Name = "Static Site S3"
        Environment = "Infra_terraform_portifólio"
    }
}

#liberando acesso público
resource "aws_s3_bucket_public_access_block" "static_site_bucket" {
    bucket = aws_s3_bucket.static_site_bucket.id

    block_public_acls       = false #não bloquear ACL publica
    block_public_policy     = false #não bloquear bucket policies públicas
    ignore_public_acls      = false #nao ignorar ACLs públicas
    restrict_public_buckets = false #não restringir buckets públicas

}
#anexando policies - definindo as preferências do proprietário da bucket
resource "aws_s3_bucket_ownership_controls" "static_site_bucket" {
  bucket = aws_s3_bucket.static_site_bucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}
#aplicando a ACL na bucket - somente leitura
resource "aws_s3_bucket_acl" "static_site_bucket" {
  depends_on = [
    aws_s3_bucket_public_access_block.static_site_bucket,
    aws_s3_bucket_ownership_controls.static_site_bucket,
  ]

  bucket = aws_s3_bucket.static_site_bucket.id
  acl    = "public-read"
}

