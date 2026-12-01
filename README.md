# CloudDeploy – Automated CI/CD Pipeline on AWS EKS

End-to-end DevOps project that automates application build, testing, containerization, and deployment using Jenkins, Docker, AWS ECR, and Amazon EKS.

## Architecture
`GitHub → Jenkins → Docker → AWS ECR → AWS EKS → Kubernetes`

1. Code pushed to GitHub
2. Jenkins executes CI/CD pipeline
3. Docker builds and tests the application
4. Image pushed to AWS ECR
5. Application deployed to AWS EKS

## Tech Stack
- AWS (EKS, ECR, IAM, VPC)
- Jenkins | Docker | Kubernetes
- Terraform | Python Flask
- Git & GitHub

## AWS Infrastructure
- Cluster: `clouddeploy-eks`
- Region: `ap-south-1` (Mumbai)
- Node Group: `clouddeploy-workers`
- Instance: `t3.small`
- Provisioned using Terraform

## Application
Python Flask application with:
- `/` – Application information
- `/health` – Health check

## Screenshots
**1. EKS Cluster Overview**
![EKS Cluster](screenshots/01-EKS-Cluster-Overview.png)

**2. EKS Node Group**
![Node Group](screenshots/02-EKS-Node-Group.png)

**3. Running Pods**
![Running Pods](screenshots/03-EKS-Running-Pods.png)

**4. Jenkins Pipeline**
![Jenkins Pipeline](screenshots/04-Jenkins-Pipeline-Success.png)

**5. Application Running**
![Application](screenshots/05-Application-Running.png)

**6. AWS ECR**
![AWS ECR](screenshots/06-AWS-ECR-Docker-Image.png)

## Key Achievements
- Automated CI/CD using Jenkins
- Docker image management with AWS ECR
- Kubernetes deployment on AWS EKS
- Infrastructure provisioning using Terraform
WS-ECR-Docker-Image.png)
