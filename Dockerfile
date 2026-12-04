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
