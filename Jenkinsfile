
pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t jen-html:latest .'
            }
        }

        stage('Stop Old Container') {
            steps {
                bat 'docker rm -f jen-html || exit /b 0'
            }
        }

        stage('Run New Container') {
            steps {
                bat 'docker run -d -p 8081:80 --name jen-html jen-html:latest'
            }
        }
    }
}
