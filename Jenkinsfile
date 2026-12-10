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
                sh "trivy fs -f json -o results.json ."
            }
        }
    }
    post {
        always{
            archiveArtifacts artifacts: 'results.json', allowEmptyArchive: true
        }
    }

}