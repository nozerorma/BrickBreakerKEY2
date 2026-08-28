.class public final Ll/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:F

.field public b:F


# virtual methods
.method public final a()F
    .locals 3

    iget v0, p0, Ll/m;->a:F

    iget v1, p0, Ll/m;->b:F

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    return v0
.end method

.method public final b()F
    .locals 3

    iget v0, p0, Ll/m;->a:F

    iget v1, p0, Ll/m;->b:F

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v0

    return v1
.end method
