pipeline {
    agent any

    parameters {
        string(
            name: 'FILE_NAME',
            defaultValue: 'jenkins-demo.txt',
            description: 'Enter file name'
        )

        string(
            name: 'FILE_CONTENT',
            defaultValue: 'Created through Jenkins',
            description: 'Enter file content'
        )
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                    terraform plan -input=false \
                    -var="filename=${FILE_NAME}" \
                    -var="content=${FILE_CONTENT}" \
                    -out=tfplan
                '''
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan'
            }
        }

        stage('Verify Resource') {
            steps {
                sh '''
                    ls -l "${FILE_NAME}"
                    cat "${FILE_NAME}"
                    terraform state list
                '''
            }
        }

        stage('Terraform Destroy Plan') {
            steps {
                sh '''
                    terraform plan -destroy -input=false \
                    -var="filename=${FILE_NAME}" \
                    -var="content=${FILE_CONTENT}" \
                    -out=tfplan-destroy
                '''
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
