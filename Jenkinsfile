
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out main branch'
                checkout([
                    $class: 'GitSCM',
                    branches: [[name: '*/main']],
                    userRemoteConfigs: [[
                        url: 'https://github.com/Rutujaa-07/clouddeploy-aws-eks.git'
                    ]]
                ])
            }
        }

        stage('Build') {
            steps {
                echo 'Building Docker Image'
                sh 'docker build -t clouddeploy-app:${BUILD_NUMBER} .'
            }
        }

        stage('Test') {
            steps {
                script {
                    sh 'docker rm -f clouddeploy-test || true'
                    try {
                        sh 'docker run -d --network clouddeploy-net --name clouddeploy-test clouddeploy-app:${BUILD_NUMBER}'
                        sh 'sleep 5'
                        sh 'curl -f http://clouddeploy-test:5000/health'
                    } finally {
                        sh 'docker rm -f clouddeploy-test || true'
                    }
                }
            }
        }

        stage('Push to AWS ECR') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'aws-ecr-credentials',
                    usernameVariable: 'AWS_ACCESS_KEY_ID',
                    passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                )]) {
                    sh '''
                        set -e
                        aws ecr get-login-password --region ap-south-1 | docker login --username AWS --password-stdin 549198690420.dkr.ecr.ap-south-1.amazonaws.com

                        docker tag clouddeploy-app:${BUILD_NUMBER} 549198690420.dkr.ecr.ap-south-1.amazonaws.com/clouddeploy-app:build-${BUILD_NUMBER}

                        docker push 549198690420.dkr.ecr.ap-south-1.amazonaws.com/clouddeploy-app:build-${BUILD_NUMBER}
                    '''
                }
            }
        }

        stage('Deploy to AWS EKS') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'aws-ecr-credentials',
                    usernameVariable: 'AWS_ACCESS_KEY_ID',
                    passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                )]) {
                    sh '''
                        set -e

                        aws eks update-kubeconfig --region ap-south-1 --name clouddeploy-eks

                        kubectl apply -f k8s-deployment.yaml

                        kubectl set image deployment/clouddeploy-app clouddeploy-app=549198690420.dkr.ecr.ap-south-1.amazonaws.com/clouddeploy-app:build-${BUILD_NUMBER}

                        kubectl rollout status deployment/clouddeploy-app --timeout=180s

                        kubectl get pods
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'CloudDeploy CI/CD Pipeline to AWS EKS Successful!'
        }
        failure {
            echo 'Pipeline Failed. Check Console Output.'
        }
    }
}
