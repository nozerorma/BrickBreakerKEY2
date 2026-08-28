.class public final Ll/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:F

.field public b:F

.field public final c:Z

.field public d:Z


# direct methods
.method public constructor <init>(FZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll/c;->a:F

    const/high16 p1, 0x441c0000    # 624.0f

    iput p1, p0, Ll/c;->b:F

    iput-boolean p2, p0, Ll/c;->c:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Ll/c;->d:Z

    return-void
.end method
