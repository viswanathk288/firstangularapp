pipeline {
    agent any
    parameters {
        gitParameter(
            name: 'BRANCH_OR_TAG', 
            type: 'PT_BRANCH_TAG', 
            defaultValue: 'master', 
            description: 'Select the branch or tag to deploy',
            sortMode: 'DESCENDING_SMART',
            selectedValue: 'DEFAULT'
        )
    }
    stages {
        stage('Checkout') {
            steps {
                // The parameter value chosen by the user is passed here dynamically
                checkout([$class: 'GitSCM', 
                    branches: [[name: "${params.BRANCH_OR_TAG}"]], 
                    userRemoteConfigs: [[url: 'https://github.com/viswanathk288/firstangularapp.git']]
                ])
            }
        }
    }
}
