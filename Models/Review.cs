using System;
using System.Collections.Generic;

namespace rmp_lite.Models;

public partial class Review
{
    public int Id { get; set; }

    public int ProfessorId { get; set; }

    public int CourseId { get; set; }

    public int Rating { get; set; }

    public int Difficulty { get; set; }

    public string? Comment { get; set; }

    public DateTime CreatedAt { get; set; }

    public virtual Course Course { get; set; } = null!;

    public virtual Professor Professor { get; set; } = null!;
}
