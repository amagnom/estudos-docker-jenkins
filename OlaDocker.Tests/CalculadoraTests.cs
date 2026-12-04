using OlaDocker;

namespace OlaDocker.Tests;

public class CalculadoraTests
{
    [Fact]
    public void Somar_DeveSomarDoisNumeros()
    {
        var calculadora = new Calculadora();

        var resultado = calculadora.Somar(2, 3);

        Assert.Equal(5, resultado);
    }
}
