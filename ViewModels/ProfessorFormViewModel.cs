using System.ComponentModel.DataAnnotations;
namespace rmp_lite.ViewModels;

public class ProfessorFormViewModel
{
    [Required, StringLength(15)]
    public string AcademicTitle { get; set; } = "";
    [Required, StringLength(55)]
    public string FirstName { get; set; } = "";
    [Required, StringLength(55)]
    public string LastName { get; set; } = "";
    [Required, StringLength(200)]
    [RegularExpression(@"^[^@\s]+@uken\.krakow\.pl$", ErrorMessage = "Podaj adres w domenie @uken.krakow.pl")]
    public string Email { get; set; } = "";
    [Required, Range(1, int.MaxValue)]
    public int? DepartmentId { get; set; }
    [Required, StringLength(10)]
    public string Room { get; set; } = "";
    [Required]
    public DateOnly? BirthDate { get; set; }
}