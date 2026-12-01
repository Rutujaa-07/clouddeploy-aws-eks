# \# CloudDeploy – Automated CI/CD Pipeline on AWS EKS

# 

# \## Project Overview

# 

# CloudDeploy is an end-to-end DevOps project that automates the application build, testing, containerization, and deployment process using Jenkins, Docker, AWS ECR, and Amazon EKS.

# 

# The project demonstrates how to build an automated CI/CD pipeline and deploy a containerized Flask application to a Kubernetes cluster on AWS.

# 

# \## Architecture

# 

# \*\*CI/CD Workflow:\*\*

# 

# 1\. Developer pushes code to GitHub.

# 2\. Jenkins fetches the latest source code.

# 3\. Docker builds the application image.

# 4\. Jenkins tests the application health endpoint.

# 5\. Docker image is pushed to Amazon ECR.

# 6\. Jenkins updates the Kubernetes deployment on Amazon EKS.

# 7\. Kubernetes manages the running application pod.

# 

# \## Technologies Used

# 

# | Technology | Purpose |

# |---|---|

# | AWS EKS | Kubernetes orchestration |

# | AWS ECR | Docker image repository |

# | AWS IAM | Access management |

# | Terraform | Infrastructure as Code |

# | Jenkins | CI/CD automation |

# | Docker | Containerization |

# | Kubernetes | Application deployment |

# | Python Flask | Web application |

# | Git \& GitHub | Version control |

# 

# \## AWS Infrastructure

# 

# Infrastructure provisioned using Terraform:

# 

# \- Custom VPC

# \- Public subnets

# \- Internet Gateway

# \- Route Table

# \- IAM roles and policies

# \- Amazon EKS cluster

# \- Managed Node Group

# 

# \*\*Cluster:\*\* `clouddeploy-eks`

# 

# \*\*Region:\*\* `ap-south-1` (Mumbai)

# 

# \*\*Node Instance Type:\*\* `t3.small`

# 

# \## Application Details

# 

# The project uses a Python Flask application.

# 

# \*\*Application endpoint:\*\*

# \- `/` – Displays application information.

# \- `/health` – Application health check.

# 

# Sample response:

# 

# ```json

# {

# &#x20; "message": "Welcome to AWS DevOps Project",

# &#x20; "project": "CloudDeploy",

# &#x20; "status": "Running",

# &#x20; "version": "2.0"

# }

# ```

# 

# \## CI/CD Pipeline Stages

# 

# \- Checkout – Fetch source code from GitHub.

# \- Build – Build Docker image.

# \- Test – Verify application health.

# \- Push to AWS ECR – Upload Docker image.

# \- Deploy to AWS EKS – Update Kubernetes deployment and verify rollout.

# 

# \## Project Structure

# 

# ```text

# clouddeploy-aws-eks/

# │

# ├── app/

# ├── docker/

# ├── jenkins/

# ├── kubernetes/

# ├── screenshots/

# ├── scripts/

# ├── terraform/

# │   ├── eks.tf

# │   ├── iam.tf

# │   ├── main.tf

# │   ├── network.tf

# │   └── outputs.tf

# │

# ├── Dockerfile

# ├── Dockerfile.jenkins

# ├── Jenkinsfile

# ├── k8s-deployment.yaml

# └── README.md

# ```

# 

# \## Project Results

# 

# \- Successfully created AWS EKS cluster.

# \- Successfully configured Jenkins CI/CD pipeline.

# \- Built and tested Docker images.

# \- Pushed images to Amazon ECR.

# \- Successfully deployed the Flask application to AWS EKS.

# \- Verified application health and Kubernetes pod status.

# 

# \## Learning Outcomes

# 

# \- Hands-on experience with AWS cloud infrastructure.

# \- Understanding CI/CD pipeline automation.

# \- Docker containerization.

# \- Kubernetes deployment and management.

# \- Infrastructure provisioning using Terraform.

# \- Integrating Jenkins with AWS services.

# 

# \## Author

# 

# \*\*Rutuja Gophane\*\*

# 

# GitHub: https://github.com/Rutujaa-07

# 

##### LinkedIn: https://www.linkedin.com/in/rutuja-gophane/


## Project Screenshots

### 1. AWS EKS Cluster Overview
![EKS Cluster](screenshots/01-EKS-Cluster-Overview.png)

### 2. EKS Node Group
![EKS Node Group](screenshots/02-EKS-Node-Group.png)

### 3. Running Kubernetes Pods
![Running Pods](screenshots/03-EKS-Running-Pods.png)

### 4. Jenkins CI/CD Pipeline
![Jenkins Pipeline](screenshots/04-Jenkins-Pipeline-Success.png)

### 5. Application Running
![Application](screenshots/05-Application-Running.png)

### 6. AWS ECR Docker Image
![AWS ECR](screenshots/06-AWS-ECR-Docker-Image.png)
