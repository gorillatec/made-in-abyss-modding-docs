#include "LibColor.h"

ULibColor::ULibColor() {
}

FLabColor ULibColor::LinearColorToLabColor(const FLinearColor& InColor) {
    const auto Decode = [](double Channel) {
        return Channel > 0.04045
            ? ::pow(Channel * (1.0 / 1.055) + 0.055 / 1.055, 2.4)
            : Channel * (1.0 / 12.92);
    };
    const auto Transform = [](double Channel) {
        return Channel > 0.008856 ? ::pow(Channel, 1.0 / 3.0) : 7.787 * Channel + 16.0 / 116.0;
    };
    const double R = Decode(InColor.R);
    const double G = Decode(InColor.G);
    const double Blue = Decode(InColor.B);
    const double X = Transform(R * 0.43394994055572506 + G * 0.37620976990331095 + Blue * 0.18984028954096394);
    const double YRaw = R * 0.2126729 + G * 0.7151522 + Blue * 0.072175;
    const double Y = YRaw > 0.008856 ? ::pow(YRaw, 1.0 / 3.0)
        : (R * 1.6560838723 + G * 5.5688901814000005) + (Blue * 0.5620267250000001 + 16.0 / 116.0);
    const double Z = Transform(R * 0.01775658275396527 + G * 0.10946796102238182 + Blue * 0.8727754562236529);
    FLabColor Result;
    Result.L = static_cast<float>(116.0 * Y - 16.0);
    Result.A = static_cast<float>(500.0 * (X - Y));
    Result.B = static_cast<float>(200.0 * (Y - Z));
    Result.Alpha = InColor.A;
    return Result;
}

FLinearColor ULibColor::LerpLabColorToLinearColor(const FLabColor& A, const FLabColor& B, float Alpha) {
    FLabColor Blended;
    Blended.L = A.L + (B.L - A.L) * Alpha;
    Blended.A = A.A + (B.A - A.A) * Alpha;
    Blended.B = A.B + (B.B - A.B) * Alpha;
    Blended.Alpha = A.Alpha + (B.Alpha - A.Alpha) * Alpha;
    return LabColorToLinearColor(Blended);
}

FLinearColor ULibColor::LerpColorUsingLab(const FLinearColor& A, const FLinearColor& B, float Alpha) {
    auto ToLab = [](const FLinearColor& C) {
        auto F = [](float T) { return T > .008856452f ? FMath::Pow(T, 1.f / 3.f) : 7.787037f * T + 16.f / 116.f; };
        float X = F((.4124564f*C.R + .3575761f*C.G + .1804375f*C.B) / .95047f);
        float Y = F(.2126729f*C.R + .7151522f*C.G + .072175f*C.B);
        float Z = F((.0193339f*C.R + .119192f*C.G + .9503041f*C.B) / 1.08883f);
        return FVector(116.f*Y-16.f, 500.f*(X-Y), 200.f*(Y-Z));
    };
    auto Inverse = [](float T) { return T > 6.f / 29.f ? T*T*T : (T - 16.f/116.f) / 7.787037f; };
    const FVector Lab = FMath::Lerp(ToLab(A), ToLab(B), Alpha);
    const float L = (Lab.X + 16.f) / 116.f;
    const float X = .95047f * Inverse(L + Lab.Y/500.f), Y = Inverse(L), Z = 1.08883f * Inverse(L - Lab.Z/200.f);
    return FLinearColor(3.2404542f*X-1.5371385f*Y-.4985314f*Z, -.969266f*X+1.8760108f*Y+.041556f*Z,
        .0556434f*X-.2040259f*Y+1.0572252f*Z, FMath::Lerp(A.A,B.A,Alpha));
}

FLinearColor ULibColor::LabColorToLinearColor(const FLabColor& InLab) {
    const double Base = 16.0 / 116.0;
    const double Lightness = InLab.L * (1.0 / 116.0);
    const double FY = Lightness + Base;
    const double FX = FY + InLab.A * 0.002;
    const double FZ = FY - InLab.B * 0.005;
    const auto Inverse = [](double Component, double Shifted) {
        const double Cube = Component * Component * Component;
        return Cube > 0.008856 ? Cube : Shifted * (1.0 / 7.787);
    };
    const double X = Inverse(FX, FX - Base);
    const double Y = Inverse(FY, Lightness);
    const double Z = Inverse(FZ, FZ - Base);
    const auto Encode = [](double Channel) {
        const double C = Channel > 0.0031308
            ? 1.055 * ::pow(Channel, 1.0 / 2.4) - 0.055
            : Channel * 12.92;
        return FMath::Clamp(static_cast<float>(C), 0.f, 1.f);
    };
    return FLinearColor(
        Encode(3.079954503474 * X - 1.5371385 * Y - 0.542566678562 * Z),
        Encode(1.8760108 * Y - 0.92125825502 * X + 0.04522664148 * Z),
        Encode(0.052887382398000005 * X - 0.2040259 * Y + 1.150609901916 * Z),
        InLab.Alpha);
}


