pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                sh 'mvn clean test'
            }
        }
    }

    post {
        always {
            // Karate HTML report
            publishHTML([
                reportDir: 'target/karate-reports',
                reportFiles: 'karate-summary.html',
                reportName: 'Karate API Test Report'
            ])

            // Surefire JUnit results
            publishTestResults(
                testResultsPattern: 'target/surefire-reports/*.xml'
            )
        }
    }
}
