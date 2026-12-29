using rmp_lite.Data;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace rmp_lite.Controllers;

public class ReviewsController : Controller
{
    private readonly AppDbContext _context;
    public ReviewsController(AppDbContext context)
    {
        _context = context;
    }
    public async Task<IActionResult> Index()
    {
        var reviews = await _context.Reviews
        .Include(r => r.Professor)
        .Include(r => r.Course)
        .AsNoTracking()
        .OrderByDescending(r => r.Rating)
        .ToListAsync();
        return View(reviews);
    }
}