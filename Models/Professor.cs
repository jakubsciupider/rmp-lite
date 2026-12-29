using System;
using System.Collections.Generic;

namespace rmp_lite.Models;

public partial class Professor
{
    public int Id { get; set; }

    public string AcademicTitle { get; set; } = null!;

    public string FirstName { get; set; } = null!;

    public string LastName { get; set; } = null!;

    public string Email { get; set; } = null!;

    public int DepartmentId { get; set; }

    public string Room { get; set; } = null!;

    public DateOnly BirthDate { get; set; }

    public virtual Department Department { get; set; } = null!;

    public virtual ICollection<Review> Reviews { get; set; } = new List<Review>();
}
