sampler uImage0 : register(s0);
float3 uColor;
float uOpacity;

float4 AstralScreenShaderFunction(float2 t0 : TEXCOORD0) : COLOR0
{
    float4 color = tex2D(uImage0, t0);
    {
        color.rgb = lerp(color.rgb, uColor, uOpacity);
    }
    return color;
}

technique Technique1
{
    pass AstralPass
    {
        PixelShader = compile ps_2_0 AstralScreenShaderFunction();
    }
}
