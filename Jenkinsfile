pipeline {
    agent any

    environment {
        PATH = "C:\\Program Files\\Docker\\Docker\\resources\\bin;%USERPROFILE%\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin;${env.PATH}"
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Fetching code from GitHub'
                checkout scm
            }
        }

        stage('Docker Check') {
            steps {
                bat '''
                    echo PATH is %PATH%
                    where docker
                    docker --version
                    docker ps
                '''
            }
        }

        stage('Build') {
            steps {
                bat 'docker build -t student-app .'
            }
        }

        stage('Stop Old Container') {
            steps {
                bat '''
                    docker ps -a -q --filter "name=^student-demo$" > nul 2>&1
                    docker rm -f student-demo > nul 2>&1 || exit /b 0
                '''
            }
        }

        stage('Run Container') {
            steps {
                bat 'docker run -d -p 5001:5000 --name student-demo student-app'
            }
        }

        stage('Success') {
            steps {
                echo 'Application deployed successfully!'
            }
        }
    }
}