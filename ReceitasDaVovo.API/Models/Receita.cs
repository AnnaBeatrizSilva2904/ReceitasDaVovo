namespace ReceitasDaVovo.API.Models;

public class Receita
{
    public int Id { get; set; }

    public string Nome { get; set; } = string.Empty;

    public string Categoria { get; set; } = string.Empty;

    public string? Imagem { get; set; }

    public string ModoPreparo { get; set; } = string.Empty;
}