# Exercício — criar um segundo pipeline, sozinho

Objetivo: repetir o processo de criar um Job no Jenkins, da ponta à
ponta, sem ajuda — pra fixar o fluxo inteiro (não só a sintaxe do
Jenkinsfile, que você já viu).

## 1) Escreva o `Jenkinsfile.simples`

Já está na raiz do repositório, com o enunciado em comentário — só
Checkout + Build, sem Test (de propósito, pra ficar mínimo).

Depois de escrever, dá commit e push:

```
git add Jenkinsfile.simples
git commit -m "Jenkinsfile.simples: pipeline minimo"
git push
```

## 2) Crie o Job novo, pela tela

1. No painel principal do Jenkins (`http://localhost:8080`), clica em
   **"New Item"** (ou **"+ Create a job"**).
2. Dá um nome (ex: `ola-docker-simples`), escolhe o tipo **Pipeline**,
   clica **OK**.
3. Na tela de configuração, desce até a seção **"Pipeline"**.
4. Em **"Definition"**, troca pra **"Pipeline script from SCM"**.
5. Em **"SCM"**, escolhe **Git**.
6. Em **"Repository URL"**, cola a URL do MESMO repositório de sempre:
   `https://github.com/amagnom/estudos-docker-jenkins.git`
7. Em **"Script Path"** (fica mais abaixo, às vezes dentro de
   "Additional Behaviours" ou direto na seção Pipeline) — troca de
   `Jenkinsfile` pra **`Jenkinsfile.simples`** (esse é o pulo do gato:
   é assim que você diz "não é o Jenkinsfile padrão, é esse outro").
8. **Save**.

## 3) Rode

Na página do Job novo, clica em **"Build Now"**. Depois clica no número
do build (ex: `#1`) → **"Console Output"** — deve mostrar só Checkout e
Build rodando (sem stage de Test).

## Se der erro

- Se reclamar que não achou `Jenkinsfile.simples`: confere se você deu
  `git push` antes de criar/rodar o Job (o Jenkins só vê o que já está
  no GitHub, não o que está só na sua máquina).
- Se a bolinha ficar vermelha: clica no "Console Output" e lê a última
  linha antes do erro — geralmente mostra exatamente o que faltou.
