using Microsoft.EntityFrameworkCore;
using ReceitasDaVovo.API.Models;

namespace ReceitasDaVovo.API.Data;

public class ReceitasDbContext : DbContext
{
    public ReceitasDbContext(
        DbContextOptions<ReceitasDbContext> options
    ) : base(options)
    {
    }

    public DbSet<Receita> Receitas { get; set; } = null!;
}