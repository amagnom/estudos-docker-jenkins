// EXERCÍCIO 2 — Jenkinsfile, espelhando o workflow do GitHub Actions que
// já vimos na teoria (build + teste), só que na sintaxe do Jenkins
// (Groovy, "pipeline" com "stages" em vez de YAML com "jobs"/"steps").
//
// Jenkins não tem o .NET instalado por padrão na imagem "jenkins/jenkins"
// — por isso o "agent" abaixo usa uma imagem Docker COM o SDK já pronta
// (o Jenkins, ele mesmo rodando num container, sobe OUTRO container só
// pra executar o pipeline — "Docker dentro de Docker").
//
// pipeline {
//     agent {
//         docker { image 'mcr.microsoft.com/dotnet/sdk:11.0' }
//     }
//     stages {
//         stage('Checkout') {
//             steps {
//                 checkout scm   // puxa o código do repositório configurado no job
//             }
//         }
//         stage('Build') {
//             steps {
//                 sh 'dotnet build EstudosDockerJenkins.slnx --configuration Release'
//             }
//         }
//         stage('Test') {
//             steps {
//                 sh 'dotnet test OlaDocker.Tests --configuration Release'
//             }
//         }
//     }
// }
//
// Descomente o bloco acima (removendo os "//" de cada linha) e ajusta se
// precisar — é literalmente o Dockerfile/workflow que já vimos, só que
// Jenkins usa Docker pra criar o AMBIENTE de execução do próprio
// pipeline, não só pra empacotar a aplicação final.
