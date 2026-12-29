using System;
using System.Collections;
using System.Reflection;
using Tomat.TML.Build.Analyzers.SourceGeneration;

namespace AssetGen;

public sealed class FixDumbIssueIForgotToFixOverAYearAgo : AssetGenerator
{
    static FixDumbIssueIForgotToFixOverAYearAgo()
    {
        var effectGeneratorType = typeof(AssetGenerator).Assembly.GetType("Tomat.TML.Build.Analyzers.SourceGeneration.EffectGenerator");
        if (effectGeneratorType?.GetField("uniform_types", BindingFlags.NonPublic | BindingFlags.Static) is not { } uniformTypesField)
        {
            return;
        }

        if (uniformTypesField.GetValue(null) is not IDictionary uniformTypes)
        {
            return;
        }

        var boolType = Enum.Parse(uniformTypesField.FieldType.GetGenericArguments()[0], "Bool");
        var boolDesc = uniformTypes[boolType];
        var vectorTypesProperty = boolDesc.GetType().GetProperty("VectorTypes");
        if (vectorTypesProperty?.GetValue(boolDesc) is string[] { Length: 0 })
        {
            vectorTypesProperty.SetValue(boolDesc, new[] { "bool", "bool[]?", "bool[]?", "bool[]?" });
            uniformTypes[boolType] = boolDesc;
        }
    }

    public override bool Eligible(AssetPath path)
    {
        return false;
    }

    public override string GenerateCode(string assemblyName, AssetFile asset, string indent)
    {
        return string.Empty;
    }
}
