pipeline{
    agent any
    // environment {
        // NGINX_IMAGE = "djdjdjdjdj"}
        // parameters{}
        // options{
            // timeout(time: 1, unit: 'HOURS')
            // buildDiscarder(logRotator(numToKeepStr: '5'))
    stages {
        stage("make a directory"){
            options{
                retry(2)
            }
            steps{
                sh """
                if [ ! -d test] then
                    mkdir test
                    else
                        echo "not built"
                    """
            }
        }
        stage("add a file to directory"){
            steps{
                sh "touch test/file.txt"
            }
        }
    }
    post {
        always{
            archiveArtifacts artifacts: 'test/file.txt', allowEmptyArchive: true
        }
    }
    }
