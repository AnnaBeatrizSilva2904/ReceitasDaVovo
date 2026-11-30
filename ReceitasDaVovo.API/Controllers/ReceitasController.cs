using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ReceitasDaVovo.API.Data;

namespace ReceitasDaVovo.API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class ReceitasController : ControllerBase
{
    private readonly ReceitasDbContext _context;

    public ReceitasController(ReceitasDbContext context)
    {
        _context = context;
    }

    // GET: api/receitas
    [HttpGet]
    public async Task<IActionResult> Listar()
    {
        var receitas = await _context.Receitas
            .AsNoTracking()
            .ToListAsync();

        return Ok(receitas);
    }

    // GET: api/receitas/1
    [HttpGet("{id:int}")]
    public async Task<IActionResult> BuscarPorId(int id)
    {
        var receita = await _context.Receitas
            .AsNoTracking()
            .FirstOrDefaultAsync(r => r.Id == id);

        if (receita == null)
        {
            return NotFound(new
            {
                mensagem = $"Receita com ID {id} não encontrada."
            });
        }

        return Ok(receita);
    }
}