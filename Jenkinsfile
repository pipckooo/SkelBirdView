pipeline {
    agent any
    environment {
            DB_USER = credentials('BIRDWATCHING_DB_USER')
            DB_PASSWORD = credentials('BIRDWATCHING_DB_PASSWORD')
            DB_NAME = credentials('BIRDWATCHING_DB_NAME')
            DB_HOST = credentials('BIRDWATCHING_DB_HOST')
            AWS_ACCESS_KEY = credentials('AWS_ACCESS_KEY')
            AWS_SECRET_KEY = credentials('AWS_SECRET_KEY')
            AWS_ACCESS_KEY_ID = credentials('AWS_ACCESS_KEY')
            AWS_SECRET_ACCESS_KEY = credentials('AWS_SECRET_KEY')
            S3_BUCKET = credentials('BIRDWATCHING_S3_BUCKET')
            SERVER1 = credentials('SERVER1')
            SERVER2 = credentials('SERVER2')
            SECRET_KEY = credentials('BIRDWATCHING_SECRET_KEY')
            BIRDWATCHING_CERTBOT_CERT = credentials('BIRDWATCHING_CERTBOT_CERT')
            BIRDWATCHING_CERTBOT_KEY = credentials('BIRDWATCHING_CERTBOT_KEY')
        }
    stages {
        stage("checkout") {
            steps {
                script {
                    def jsonAccessKeyId = AWS_ACCESS_KEY_ID
                    def jsonObjAccessKeyId = readJSON text: jsonAccessKeyId
                    AWS_ACCESS_KEY_ID = jsonObjAccessKeyId['AWS_ACCESS_KEY']

                    def jsonSecretAccessKey = AWS_SECRET_ACCESS_KEY
                    def jsonObjSecretAccessKey = readJSON text: jsonSecretAccessKey
                    AWS_SECRET_ACCESS_KEY = jsonObjSecretAccessKey['AWS_SECRET_KEY']
                }
            }


        }
        stage("Execute Ansible pipeline for web-servers") {
            steps {
                ansiblePlaybook credentialsId: 'jenkins-key',
                                disableHostKeyChecking: true,
                                inventory: 'playbooks/vars/inventory-aws_ec2.yml',
                                playbook: 'playbooks/web-servers.yml'
            }
        }

        stage("Execute Ansible pipeline for load-balancer") {
            steps {
                ansiblePlaybook credentialsId: 'jenkins-key',
                                disableHostKeyChecking: true,
                                inventory: 'playbooks/vars/inventory-aws_ec2.yml',
                                playbook: 'playbooks/load-balancer.yml'
            }
        }
    }
    post { 
        always { 
            cleanWs()
        }
    }
}
