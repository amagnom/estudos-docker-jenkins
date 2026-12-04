# ======================================================================
# A IDEIA CENTRAL DE QUALQUER MULTI-STAGE BUILD (fixar isso, o resto é
# só detalhe de sintaxe):
#
#   Estágio 1 = DESCARTÁVEL, com a ferramenta PESADA (compilador/SDK).
#   Estágio 2 = só com o NECESSÁRIO pra RODAR/SERVIR o resultado.
#
# Pra .NET, "o necessário pra rodar" é o runtime (ainda precisa EXECUTAR
# o .dll). Pra um front buildado (React/Vite), "o necessário pra servir"
# é só um servidor web (ex: Nginx) — nem precisa de Node no estágio 2,
# porque o resultado já é HTML/CSS/JS estático, sem nada pra "executar".
# A regra não é "mesma linguagem nos dois estágios", é "só leva pro
# estágio final o que for indispensável pra operar o resultado".
# ======================================================================

# EXERCÍCIO 1 — Dockerfile multi-stage, bem simples, pro console OlaDocker.
#
# 1) Primeiro estágio ("build"): parte de uma imagem com o SDK do .NET —
#    confere o <TargetFramework> do OlaDocker.csproj (hoje é net11.0,
#    então a imagem é mcr.microsoft.com/dotnet/sdk:11.0), copia todo o
#    código pra dentro do container (COPY . .) e publica o projeto:
#      dotnet publish OlaDocker -c Release -o /app
#
# 2) Segundo estágio ("final"): parte de uma imagem SÓ com o runtime
#    (mcr.microsoft.com/dotnet/runtime:11.0 — sem "aspnet", esse projeto
#    é console, não Web API), copia o resultado publicado do estágio
#    anterior (COPY --from=build /app .) e define o ENTRYPOINT:
#      ENTRYPOINT ["dotnet", "OlaDocker.dll"]
#
# Depois de escrever, pelo terminal (nesta pasta):
#   docker build -t ola-docker .
#   docker run ola-docker
#
# Deve imprimir "Olá, Docker!" e "2 + 3 = 5" — direto de dentro do
# container, sem você ter o .NET instalado "nativamente" seria necessário
# pra rodar (o container já traz o runtime embutido).

FROM mcr.microsoft.com/dotnet/sdk:11.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish OlaDocker -c Release -o /app

FROM mcr.microsoft.com/dotnet/runtime:11.0 AS final
WORKDIR /app
COPY --from=build /app .
ENTRYPOINT ["dotnet", "OlaDocker.dll"]
