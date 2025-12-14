pipeline {
    agent any

    tools {
        maven 'Maven-3.6.2'
        jdk 'OpenJDK8'
    }

    stages {
        stage('Build and Test') {
            steps {
                sh '''
                  mvn -f app/pom.xml clean verify
                '''
            }
        }
    }

    post {
        success {
            echo 'thumbnailer build verified successfully'
        }
        failure {
            echo 'thumbnailer build failed'
        }
    }
}

