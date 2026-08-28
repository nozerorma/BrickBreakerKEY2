.class public final Ll/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public c:F


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll/e;->a:I

    iput p2, p0, Ll/e;->b:I

    const p1, 0x3eb33333    # 0.35f

    iput p1, p0, Ll/e;->c:F

    return-void
.end method
