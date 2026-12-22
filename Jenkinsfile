pipeline {
    agent any
    stages {
        stage ("Build") {
            steps {
                echo "git checkout"
                echo "mvn Build Happening Here"
            }
        }
        stage ("develop-deployment") {
            when {
                branch "develop"
            }
            steps {
                echo " deploying to Dev Env is Happening Here.."
            }
        }
        stage ("Deploy") {
            steps {
                echo "Tomcat deployment is Happening Here.."
            }
        }
    }
}
