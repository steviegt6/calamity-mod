sampler uImage0 : register(s0);
float uTime;

float4 PixelShaderFunction(float2 t0 : TEXCOORD0) : COLOR0
{
    // preshader
    float c0 = uTime * 3.141;
    // 0.190985932 * tau = 1.2
    float c1 = (sin(uTime * 1.2) * 0.5 + 0.5) * 0.01 + 0.025;

    // float4 c3 = float4(31.415, 1 / tau, 0.5, 1.3);
    // float4 c4 = float4(tau, -pi, 2.1, 0.45);
    // float4 c5 = float4(1.3 / tau, 0.5, 0.325, 0.08);
    // float4 c6 = float4(1, 0, 0, 0);
    float4 r0;
    float2 r1;
    float4 r2;
    r0.xw = float2(31.415, 1.3);
    r0.x = t0.y * r0.x + c0;
    r1.y = sin(r0.x);
    r0.x = r1.y * c1 + t0.x;

    r0.z = r0.x * r0.w + uTime;
    r0.z = t0.y * 2.1 + r0.z;
    r1.y = sin(r0.z * 1.3);

    r0.y = t0.y;
    r0 = tex2D(uImage0, r0.xy);
    r2.xyz = r1.y * float3(0.45, 0.325, 0.08) + r0.xyz;
    r2.w = 1.0;
    r0 = r0.w * r2;
    return r0;
}

technique Technique1
{
    pass DistortionPass
    {
        PixelShader = compile ps_2_0 PixelShaderFunction();
    }
}
