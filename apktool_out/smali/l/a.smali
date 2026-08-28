.class public final Ll/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F

.field public final e:F

.field public f:Z

.field public g:F


# direct methods
.method public constructor <init>(FFFFZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll/a;->a:F

    iput p2, p0, Ll/a;->b:F

    iput p3, p0, Ll/a;->c:F

    iput p4, p0, Ll/a;->d:F

    const/high16 p1, 0x40c00000    # 6.0f

    iput p1, p0, Ll/a;->e:F

    iput-boolean p5, p0, Ll/a;->f:Z

    const/4 p1, 0x0

    iput p1, p0, Ll/a;->g:F

    return-void
.end method
