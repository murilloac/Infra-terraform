# 🚀 Provisionamento AWS com Terraform + GitHub Actions  
## EC2 + S3 Static Website

Projeto automação de provisionamento de infraestrutura na AWS utilizando **Terraform** como ferramenta de **Infraestrutura como Código (IaC)** e **GitHub Actions** para orquestração de pipelines CI/CD.

O repositório foi estruturado para provisionar dois recursos principais na AWS:

- **Instância EC2 Ubuntu** para simulação de servidor Linux
- **Bucket S3 configurado para hospedagem de site estático**

O objetivo é apresentar um modelo simples, reutilizável e escalável para automação de recursos em nuvem, com foco em práticas de **DevOps** e **Cloud Computing**.

---

## 📌 Objetivo do Projeto

**Portfólio DevOps/Cloud** conhecimentos em:

- Provisionamento automatizado de infraestrutura na AWS
- Uso de **Terraform** para definição declarativa de recursos
- Integração com **GitHub Actions** para execução de pipelines CI/CD
- Criação de ambiente Linux em EC2
- Configuração de bucket S3 para hospedagem de site estático
- Estruturação de projeto pronta para execução real em ambiente cloud

> ⚠️ **Observação importante:**  
> Este projeto foi mantido em modo de demonstração e **não está conectado ativamente a uma conta AWS** no repositório público.  
> A infraestrutura está totalmente preparada e funcional, sendo necessário apenas configurar as credenciais da AWS via **GitHub Secrets** para execução real.

---

## 🛠️ Tecnologias Utilizadas

- **Terraform**
- **AWS EC2**
- **AWS S3**
- **GitHub Actions**
- **Ubuntu Server**
- **YAML**
- **Infraestrutura como Código (IaC)**

---

## 📂 Estrutura do Projeto

```bash
.
├── .github/
│   └── workflows/
│       ├── provision-t2micro-linux.yaml
│       └── provision-s3-static-site.yaml
└── models-terraform/
    ├── ec2-linux/
    │   └── ec2-linux-t2micro.tf
    └── s3-static-bucket/
        └── site-static-s3.tf
