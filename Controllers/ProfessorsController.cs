using rmp_lite.Data;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace rmp_lite.Controllers;

public class ProfessorsController : Controller
{
    private readonly AppDbContext _context;
    public ProfessorsController(AppDbContext context)
    {
        _context = context;
    }
    public async Task<IActionResult> Index()
    {
        var professors = await _context.Professors
        .Include(p => p.Department)
        .AsNoTracking()
        .ToListAsync();
        return View(professors);
    }
}