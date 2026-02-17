# Tech Challenge - Fase 3: Infraestrutura Kubernetes (Terraform)

Este repositório compõe a entrega da **Fase 3** do Pós-Tech SOAT. Ele é responsável exclusivamente pelo provisionamento do cluster **Kubernetes (Amazon EKS)** na AWS, utilizando **Terraform**.

Seguindo as boas práticas de GitOps e a arquitetura de referência do projeto, a infraestrutura de orquestração foi isolada neste repositório para permitir a gestão independente do ciclo de vida do cluster, sem acoplamento com a aplicação ou banco de dados.

## 🏗 Arquitetura

Este projeto provisiona um cluster **Amazon EKS (Elastic Kubernetes Service)** e um Node Group gerenciado. Devido às restrições do ambiente **AWS Academy**, a infraestrutura reutiliza recursos de rede e identidade existentes.

```mermaid
graph TD
    User[DevOps / CI/CD] -->|Terraform Apply| AWS
    subgraph AWS Cloud [AWS Academy - us-east-1]
        subgraph VPC [Default VPC]
            EKS[Control Plane EKS]
            subgraph Subnets
                Node1[Node t3.small]
                Node2[Node t3.small]
            end
        end
        IAM[IAM LabRole] -.->|Permissões| EKS
        IAM -.->|Permissões| Node1
        IAM -.->|Permissões| Node2
    end
```
O diagrama acima ilustra o cluster EKS utilizando a VPC padrão e o LabRole obrigatório do Academy.

### 📂 Estrutura do Projeto
```.
├── .github/workflows   # Pipelines de CI/CD (Terraform Plan & Apply)
├── infra
│   ├── main.tf         # Definição do Cluster EKS e Node Groups
│   ├── provider.tf     # Configuração AWS e Backend S3
│   ├── variables.tf    # Variáveis (Nome do cluster, região)
│   └── outputs.tf      # Outputs (Endpoint do Cluster, Kubeconfig info)
└── README.md           # Documentação
```
### ⚙️ Pré-requisitos
Para executar este projeto, você precisará de:

- Terraform instalado (v1.5+).
- AWS CLI instalado e configurado.
- kubectl instalado (para interagir com o cluster após a criação).
- Conta no AWS Academy com as credenciais ativas.

### 💻 Como Executar Localmente
1. Configure as credenciais:
```
export AWS_ACCESS_KEY_ID="seu_access_key"
export AWS_SECRET_ACCESS_KEY="sua_secret_key"
export AWS_SESSION_TOKEN="seu_session_token"
```
2. Inicialize e Planeje:
```
terraform init
terraform plan
```
3. Aplique a infraestrutura: <br>
Atenção: A criação de um cluster EKS leva entre 15 a 20 minutos.
```
terraform apply -auto-approve
```
### ☸️ Acessando o Cluster (kubectl)
Após o Terraform finalizar a criação, você precisa configurar seu kubectl local para se comunicar com o novo cluster na AWS:
```
aws eks update-kubeconfig --region us-east-1 --name soat-k8s-cluster
```
Teste a conexão listando os nós:
```
kubectl get nodes
```
Se os nós aparecerem como `Ready`, o cluster está pronto para receber a aplicação.


### ⚠️ Notas sobre AWS Academy
Para garantir o funcionamento no ambiente de laboratório restrito:

- IAM Role: O cluster e os nós utilizam a role pré-definida LabRole (via data.aws_iam_role), pois a criação de novas roles administrativas é bloqueada.

- VPC: O cluster é implantado na VPC Padrão (Default VPC) para evitar limites de criação de VPCs e EIPs.

- Instâncias: Utilizamos t3.small (ou superior, se permitido), pois t3.micro não possui recursos suficientes para rodar os agentes do Kubernetes (kubelet) de forma estável.

- Backend S3: O estado é salvo em um bucket S3 com uma chave distinta (eks/terraform.tfstate) para não conflitar com o estado do banco de dados