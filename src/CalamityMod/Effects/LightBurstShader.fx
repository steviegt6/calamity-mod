sampler uImage0 : register(s0);
sampler uImage1 : register(s1);
sampler uImage2 : register(s2);
sampler uImage3 : register(s3);
float3 uColor;
float3 uSecondaryColor;
float2 uScreenResolution;
float2 uScreenPosition;
float2 uTargetPosition;
float2 uDirection;
float uOpacity;
float uTime;
float uIntensity;
float uProgress;
float2 uImageSize1;
float2 uImageSize2;
float2 uImageSize3;
float2 uImageOffset;
float uSaturation;
float4 uSourceRect;
float2 uZoom;

float4 WhiteFilter(float2 coords : TEXCOORD0) : COLOR0
{
    float4 color = tex2D(uImage0, ((coords.x + sin(uTime)) % 1, coords.y));
    float2 targetCoords = coords - ((uTargetPosition - uScreenPosition) / (1370, 1370));
    float dotCoords = dot(targetCoords / (1 - uProgress), targetCoords / (1 - uProgress));
    if (uProgress == 1)
        dotCoords = dot(targetCoords / 0.01, targetCoords / 0.01);
    return lerp(color, lerp((1, 1, 1), color, uProgress), 1.0 - saturate(dotCoords));
}

technique Technique1
{
    pass BurstPass
    {
        PixelShader = compile ps_2_0 WhiteFilter();
    }
}