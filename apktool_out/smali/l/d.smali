.class public final Ll/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:F

.field public b:F

.field public final c:Ll/n;

.field public d:Z


# direct methods
.method public constructor <init>(FFLl/n;)V
    .locals 1

    const-string v0, "type"

    invoke-static {p3, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll/d;->a:F

    iput p2, p0, Ll/d;->b:F

    iput-object p3, p0, Ll/d;->c:Ll/n;

    const/4 p1, 0x1

    iput-boolean p1, p0, Ll/d;->d:Z

    return-void
.end method
