using System;
using System.Collections.Generic;
using System.Linq;

namespace ranonlinemmorpghelper2026;

public static class BuildInfo
{
public sealed record Score(string Name, int Points);

    public const string Version = "3epm-8ab626";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IEnumerable<Score> Ranked()
        => TOPICS.Select((t, i) => new Score(t, i * 7 + 3));
}
// page-3epm-8ab626
