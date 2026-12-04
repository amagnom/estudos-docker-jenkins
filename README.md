# Estudos Docker + Jenkins

Projeto mínimo, separado do `EstudosDotNet`, só pra praticar Docker e um
pipeline de CI/CD com Jenkins. `OlaDocker` é um console bem simples
(soma 2 números) + `OlaDocker.Tests` com 1 teste xUnit — o suficiente pra
ter um "build" e um "teste" de verdade pra automatizar.

## 1) Docker — implemente o `Dockerfile`

Já está na raiz desta pasta, com o enunciado em comentário. Depois de
escrever:

```
docker build -t ola-docker .
docker run ola-docker
```

Deve imprimir "Olá, Docker!" e "2 + 3 = 5".

## 2) Subir o Jenkins (via Docker — mais simples que instalar nativo)

```
docker run -d --name jenkins -p 8080:8080 -p 50000:50000 -v jenkins_home:/var/jenkins_home jenkins/jenkins:lts
```

- `-p 8080:8080` — painel web do Jenkins, em `http://localhost:8080`.
- `-v jenkins_home:/var/jenkins_home` — guarda a configuração do Jenkins
  num volume Docker, pra não perder tudo se o container for recriado.

Primeiro acesso (`http://localhost:8080`) pede uma senha inicial — pega
ela assim:

```
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Depois disso: "Install suggested plugins" (padrão, deixa instalar tudo),
cria seu usuário admin, e pronto.

**Gere um API Token** (opcional, só se quiser que eu crie o Job e dispare
o build por você, sem precisar fazer isso pela tela): clica no seu nome
(canto superior direito) → **Configure** → **API Token** → **Add new
Token** → copia o valor. Me passa esse token + seu nome de usuário.

## 3) Subir este repositório pro GitHub

O Jenkins vai precisar puxar o código de algum lugar — mais simples usar
o GitHub (mais parecido com o mundo real) do que tentar apontar pra pasta
local por dentro do container:

1. No GitHub, cria um repositório novo **vazio** (sem README/gitignore —
   já temos os nossos), ex: `estudos-docker-jenkins`.
2. Aqui no terminal, dentro desta pasta:

```
git remote add origin https://github.com/amagnom/estudos-docker-jenkins.git
git branch -M main
git push -u origin main
```

(Na primeira vez, deve abrir o navegador pedindo pra autorizar — é aí que
o login de verdade da sua conta do GitHub entra, diferente da configuração
de nome/e-mail que já fizemos.)

## 4) Implemente o `Jenkinsfile`

Também já está na raiz, com o enunciado (`agent any` — o SDK do .NET já
foi instalado direto dentro do container do Jenkins, não precisa de
"Docker dentro do Docker"). Depois de escrever e dar push, criar o Job:

**Pela tela** (recomendado pelo menos essa primeira vez, pra ver como é):
1. "New Item" → nome (ex: `ola-docker-ci`) → tipo **Pipeline**.
2. Na configuração do job, em "Pipeline" → "Definition": escolhe
   **"Pipeline script from SCM"** → SCM: **Git** → cola a URL do seu
   repositório GitHub.
3. Salva, clica em **"Build Now"**.
4. Acompanha o log do build (link "Console Output") — deve mostrar o
   `dotnet build` e `dotnet test` rodando, com o resultado dos testes.

**Ou automatizado**: se você gerou o API Token no passo 2, me avisa que
eu crio o Job e disparo o "Build Now" via API do Jenkins, sem precisar
clicar em nada — você só confere o resultado depois.

## TODO

- [ ] `Dockerfile` — build multi-stage.
- [ ] `docker build` + `docker run` funcionando.
- [ ] Jenkins rodando em `http://localhost:8080`.
- [ ] Usuário admin criado (assistente inicial completo).
- [ ] Repositório no GitHub, com `git push` feito.
- [ ] `Jenkinsfile` — pipeline com stages de Checkout/Build/Test.
- [ ] Job criado no Jenkins, "Build Now" passando verde.
