using System;
using System.Collections.Generic;

namespace rmp_lite.Models;

public partial class ReviewAudit
{
    public int Id { get; set; }

    public int ReviewId { get; set; }

    public string Operation { get; set; } = null!;

    public DateTime ChangedAt { get; set; }
}
