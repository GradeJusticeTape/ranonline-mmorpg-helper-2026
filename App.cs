using System;
using System.Collections.Generic;
using System.Linq;

namespace ranonlinemmorpghelper2026;

public static class BuildInfo
{
    public const string Version = "3epm-8ab626";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// page-3epm-8ab626
# 7pc67a
