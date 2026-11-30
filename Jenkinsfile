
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
                sh 'docker build -t clouddeploy-app:v1 .'
            }
        }

        stage('Test') {
            steps {
                script {
                    sh 'docker rm -f clouddeploy-test || true'
                    try {
                        sh 'docker run -d --network clouddeploy-net --name clouddeploy-test clouddeploy-app:v1'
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

                        docker tag clouddeploy-app:v1 549198690420.dkr.ecr.ap-south-1.amazonaws.com/clouddeploy-app:build-${BUILD_NUMBER}

                        docker push 549198690420.dkr.ecr.ap-south-1.amazonaws.com/clouddeploy-app:build-${BUILD_NUMBER}
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying to Local Kubernetes'
                sh 'kubectl apply -f kubernetes/'
                sh 'kubectl rollout status deployment/clouddeploy --timeout=120s'
            }
        }
    }

    post {
        success {
            echo 'CloudDeploy CI/CD Pipeline Successful!'
        }
        failure {
            echo 'Pipeline Failed. Check Console Output.'
        }
    }
}
