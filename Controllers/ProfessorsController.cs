using rmp_lite.Data;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using rmp_lite.Models;
using rmp_lite.ViewModels;
using Microsoft.AspNetCore.Mvc.Rendering;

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

    public async Task<IActionResult> Details(int id)
    {
        var professor = await _context.Professors
        .Include(e => e.Department)
        .AsNoTracking()
        .FirstOrDefaultAsync(e => e.Id == id);

        if (professor is null)
        {
            return NotFound();
        }

        return View(professor);
    }

    private async Task LoadOptionsAsync()
    {
        ViewBag.Departments = new SelectList(
            await _context.Departments.OrderBy(d => d.Name)
            .ToListAsync(), "Id", "Name");

    }

    [HttpGet]
    public async Task<IActionResult> Create()
    {
        await LoadOptionsAsync();
        return View(new ProfessorFormViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(ProfessorFormViewModel form)
    {
        if (ModelState.IsValid)
        {
            if (!await _context.Departments.AnyAsync(
            d => d.Id == form.DepartmentId))
                ModelState.AddModelError(nameof(form.DepartmentId),
                "Wybierz istniejący dział.");

        }
        if (ModelState.IsValid)
        {
            var professor = new Professor
            {   
                AcademicTitle = form.AcademicTitle,
                FirstName = form.FirstName,
                LastName = form.LastName,
                Email = form.Email,
                DepartmentId = form.DepartmentId!.Value,
                Room = form.Room,
                BirthDate = form.BirthDate!.Value
            };

            _context.Professors.Add(professor);
            try
            {
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            catch (DbUpdateException)
            {
                ModelState.AddModelError("",
                "Nie zapisano danych. Sprawdź ograniczenia bazy.");
            }
        }
        await LoadOptionsAsync();
        return View(form);
    }
}