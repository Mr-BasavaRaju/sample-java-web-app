pipeline {
    agent any
    stages {
        stage ("Build") {
            steps {
                echo "git checkout"
                echo "mvn Build Happening Here"
            }
        }
        stage ("Deploy") {
            steps {
                echo "Tomcat deployment is Happening Here.."
            }
        }
    }
}
