using System;
using System.Collections.Generic;

namespace rmp_lite.Models;

public partial class Professor
{
    public int Id { get; set; }

    public string FirstName { get; set; } = null!;

    public string LastName { get; set; } = null!;

    public int DepartmentId { get; set; }

    public decimal AvgRating { get; set; }

    public virtual Department Department { get; set; } = null!;

    public virtual ICollection<Review> Reviews { get; set; } = new List<Review>();
}
