pipeline {
    agent any

    stages {
        stage('Run Robot Framework Test') {
            steps {
                sh '''
                    robot \
                    --outputdir results \
                    tests/Lab8.robot
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'results/**', fingerprint: true
        }
    }
}
