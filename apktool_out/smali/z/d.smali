.class public final Lz/d;
.super Lz/e;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# virtual methods
.method public final a(I)I
    .locals 1

    sget-object v0, Lz/e;->a:Lz/a;

    invoke-virtual {v0, p1}, Lz/a;->a(I)I

    move-result p1

    return p1
.end method

.method public final b()F
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()I
    .locals 1

    sget-object v0, Lz/e;->a:Lz/a;

    invoke-virtual {v0}, Lz/a;->c()I

    move-result v0

    return v0
.end method

.method public final d(I)I
    .locals 1

    sget-object v0, Lz/e;->a:Lz/a;

    invoke-virtual {v0, p1}, Lz/e;->d(I)I

    move-result p1

    return p1
.end method
