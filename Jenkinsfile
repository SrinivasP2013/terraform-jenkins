pipeline {
    agent { label 'linux-agent' }

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform version'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -input=false'
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -input=false -out=tfplan'
            }
        }

        stage('Approve Apply') {
            steps {
                input message: 'Approve Terraform Apply?',
                      ok: 'Proceed'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan'
            }
        }

        stage('Verify Resource') {
            steps {
                sh 'ls -l jenkins-demo.txt'
                sh 'cat jenkins-demo.txt'
                sh 'terraform state list'
            }
        }

        stage('Terraform Destroy Plan') {
            steps {
                sh 'terraform plan -destroy -input=false -out=tfplan-destroy'
            }
        }

        stage('Approve Destroy') {
            steps {
                input message: 'Approve Terraform Destroy?',
                      ok: 'Proceed'
            }
        }

        stage('Terraform Destroy') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan-destroy'
            }
        }
    }

    post {
        success {
            echo 'Terraform lifecycle completed successfully!'
        }
        failure {
            echo 'Terraform pipeline failed!'
        }
    }
}
