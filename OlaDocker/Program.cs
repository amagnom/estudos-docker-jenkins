using OlaDocker;

var calculadora = new Calculadora();
Console.WriteLine("Olá, Docker!");
Console.WriteLine($"2 + 3 = {calculadora.Somar(2, 3)}");

// Lê uma variável de ambiente — é exatamente isso que o docker-compose
// injeta via "environment:" no YAML. Se não vier de fora (ex: rodando
// "docker run" direto, sem compose), usa um valor padrão só pra não dar
// null.
var conexao = Environment.GetEnvironmentVariable("MINHA_CONEXAO") ?? "(nenhuma — rodando sem docker-compose)";
Console.WriteLine($"Connection string recebida: {conexao}");
