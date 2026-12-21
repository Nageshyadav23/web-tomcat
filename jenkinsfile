pipeline {
    agent any

    stages {
        stage('code-build') {
            steps {
                 sh "mvn clean package"
            }
        }
        stage('Image-build') {
            steps {
                sh 'docker build -t nageshyadavc/tomcat:v1 .'
            }
        }
        stage('img-push') {
            steps {
                script{
                    withDockerRegistry(credentialsId: 'docker') {
                         sh ' docker push nageshyadavc/tomcat:v1'
                             }
                    }
               
            }
        }
        stage('Deploy') {
            steps {
              sh 'docker run -itd --name app1 -p 8085:8080 nageshyadavc/tomcat:v1'
            }
        }
    }
}
