sampler uImage0 : register(s0);
float uTime;

float4 PixelShaderFunction(float2 uv : TEXCOORD0) : COLOR0
{
    float phase = uTime * 3.141;
    float amplitude = (sin(uTime * 1.2) * 0.5 + 0.5) * 0.01 + 0.025;
    {
        uv.x += amplitude * sin(31.415 * uv.y + phase);
    }
    
    float glowFactor = sin(1.3 * (1.3 * uv.x + uTime + 2.1 * uv.y));
    float4 color = tex2D(uImage0, uv);
    return color.a * float4(color.rgb + glowFactor * float3(0.45, 0.325, 0.08), 1.0);
}

technique Technique1
{
    pass DistortionPass
    {
        PixelShader = compile ps_2_0 PixelShaderFunction();
    }
}
