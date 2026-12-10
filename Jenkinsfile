pipeline{
    agent any
    // environment{
    //NGINX_IMAGE = "dfbdfbdfbdfbdfbbdf"}
    // parameters{}
    // options{
    //    timestamps()
    //    timeout()}

    stages{
        stage("Init"){
            steps{
                echo "Initialising pipeline"
            }
        }
        stage("Security Scan"){
            steps{
                sh "trivy fs -format json -o results.json ."
            }
        }
        stage("Build"){
            steps{
                sh "docker build -t app ."
            }
        }
        stage("Deploy"){
            steps{
                sh "docker run -d -p 5500:80 --name appcontainer app"
            }
        }
    }
    post {
        always{
            archiveArtifacts artifacts: 'results.json', allowEmptyArchive: true
        }
    }

}