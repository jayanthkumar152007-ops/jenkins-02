pipeline {
    agent any

    environment {
        PATH = "C:\\Program Files\\Docker\\Docker\\resources\\bin;${env.PATH}"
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
                bat 'where docker'
                bat 'docker --version'
                bat 'docker ps'
            }
        }

        stage('Build Image') {
            steps {
                bat 'docker build -t student-app .'
            }
        }

        stage('Stop Old Container') {
            steps {
                bat 'docker rm -f student-demo 2>nul || exit /b 0'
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