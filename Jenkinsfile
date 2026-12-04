// Pipeline Jenkins — build + teste, mesmo espírito do workflow do GitHub
// Actions que já vimos na teoria (checkout → build → test), só que na
// sintaxe do Jenkins (Groovy, "pipeline"/"stages"/"steps" em vez de
// YAML com "jobs"/"steps").
//
// "agent any" = roda direto no nó do Jenkins (aqui, o próprio container
// do Jenkins, onde já instalamos o SDK do .NET) — mais simples do que
// "agent { docker {...} }", que exigiria dar ao Jenkins acesso ao Docker
// do host ("Docker dentro do Docker"), só pra criar um container novo a
// cada build. Pra esse exercício, instalar o SDK uma vez no próprio
// Jenkins já resolve.
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm   // puxa o código do repositório configurado no Job
            }
        }

        stage('Build') {
            steps {
                sh 'dotnet build EstudosDockerJenkins.slnx --configuration Release'
            }
        }

        stage('Test') {
            steps {
                sh 'dotnet test OlaDocker.Tests --configuration Release'
            }
        }
    }
}
