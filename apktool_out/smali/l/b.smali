.class public final Ll/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public c:I

.field public final d:Z

.field public final e:I

.field public f:Z


# direct methods
.method public constructor <init>(IIIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll/b;->a:I

    iput p2, p0, Ll/b;->b:I

    iput p3, p0, Ll/b;->c:I

    iput-boolean p4, p0, Ll/b;->d:Z

    iput p3, p0, Ll/b;->e:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Ll/b;->f:Z

    return-void
.end method
