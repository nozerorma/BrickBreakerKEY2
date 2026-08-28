.class public final Ll/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final I:Ljava/util/ArrayList;


# instance fields
.field public A:F

.field public B:F

.field public C:I

.field public D:F

.field public E:F

.field public F:I

.field public final G:Lz/f;

.field public H:Z

.field public final a:Lx/k;

.field public b:Ll/i;

.field public c:Ll/i;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public final i:Ljava/util/ArrayList;

.field public j:Ljava/util/List;

.field public final k:Ljava/util/ArrayList;

.field public final l:Ljava/util/ArrayList;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/util/ArrayList;

.field public final o:Ll/m;

.field public p:Ll/n;

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:F

.field public v:F

.field public w:Z

.field public x:Ljava/lang/String;

.field public y:F

.field public z:F


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget-object v0, Ll/n;->f:Lr/a;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lp/b;

    invoke-direct {v2, v0}, Lp/b;-><init>(Lp/e;)V

    :cond_0
    :goto_0
    invoke-virtual {v2}, Lp/b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Lp/b;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ll/n;

    sget-object v4, Ll/n;->d:Ll/n;

    if-eq v3, v4, :cond_0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    sput-object v1, Ll/g;->I:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Li/c;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll/g;->a:Lx/k;

    sget-object p1, Ll/i;->a:Ll/i;

    iput-object p1, p0, Ll/g;->b:Ll/i;

    iput-object p1, p0, Ll/g;->c:Ll/i;

    const/4 p1, 0x3

    iput p1, p0, Ll/g;->f:I

    const/4 p1, 0x1

    iput p1, p0, Ll/g;->g:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll/g;->i:Ljava/util/ArrayList;

    sget-object p1, Lp/p;->a:Lp/p;

    iput-object p1, p0, Ll/g;->j:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll/g;->k:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll/g;->l:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll/g;->m:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll/g;->n:Ljava/util/ArrayList;

    new-instance p1, Ll/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x43710000    # 241.0f

    iput v0, p1, Ll/m;->a:F

    const/high16 v0, 0x42ae0000    # 87.0f

    iput v0, p1, Ll/m;->b:F

    iput-object p1, p0, Ll/g;->o:Ll/m;

    const-string p1, ""

    iput-object p1, p0, Ll/g;->x:Ljava/lang/String;

    const/high16 p1, 0x43870000    # 270.0f

    iput p1, p0, Ll/g;->z:F

    const/16 p1, 0xfa0

    iput p1, p0, Ll/g;->C:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    new-instance p1, Lz/f;

    long-to-int v2, v0

    const/16 v3, 0x20

    shr-long/2addr v0, v3

    long-to-int v0, v0

    not-int v1, v2

    shl-int/lit8 v3, v2, 0xa

    ushr-int/lit8 v4, v0, 0x4

    xor-int/2addr v3, v4

    invoke-direct {p1}, Lz/e;-><init>()V

    iput v2, p1, Lz/f;->b:I

    iput v0, p1, Lz/f;->c:I

    const/4 v4, 0x0

    iput v4, p1, Lz/f;->d:I

    iput v4, p1, Lz/f;->e:I

    iput v1, p1, Lz/f;->f:I

    iput v3, p1, Lz/f;->g:I

    or-int/2addr v0, v2

    or-int/2addr v0, v1

    if-eqz v0, :cond_1

    :goto_0
    const/16 v0, 0x40

    if-ge v4, v0, :cond_0

    invoke-virtual {p1}, Lz/f;->c()I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput-object p1, p0, Ll/g;->G:Lz/f;

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Initial state must have at least one non-zero element."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static e(Ll/a;)V
    .locals 8

    iget v0, p0, Ll/a;->c:F

    mul-float/2addr v0, v0

    iget v1, p0, Ll/a;->d:F

    mul-float/2addr v1, v1

    add-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    return-void

    :cond_0
    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v0

    iget v3, p0, Ll/a;->d:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v2

    if-ltz v3, :cond_1

    return-void

    :cond_1
    iget v3, p0, Ll/a;->d:F

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    const/high16 v6, -0x40800000    # -1.0f

    if-nez v5, :cond_3

    :cond_2
    move v3, v6

    goto :goto_0

    :cond_3
    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    move v3, v1

    :goto_0
    iget v5, p0, Ll/a;->c:F

    cmpg-float v7, v5, v4

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    cmpl-float v5, v5, v4

    if-lez v5, :cond_5

    goto :goto_1

    :cond_5
    move v1, v6

    :goto_1
    mul-float/2addr v2, v3

    iput v2, p0, Ll/a;->d:F

    mul-float/2addr v0, v0

    mul-float/2addr v2, v2

    sub-float/2addr v0, v2

    cmpg-float v2, v0, v4

    if-gez v2, :cond_6

    goto :goto_2

    :cond_6
    move v4, v0

    :goto_2
    float-to-double v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    mul-float/2addr v0, v1

    iput v0, p0, Ll/a;->c:F

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    iget-object v0, p0, Ll/g;->b:Ll/i;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lf/b;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_0
    iget-object v0, p0, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->f:Ll/i;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ll/g;->c:Ll/i;

    iput-object v0, p0, Ll/g;->b:Ll/i;

    goto/16 :goto_1

    :cond_0
    sget-object v2, Ll/i;->c:Ll/i;

    if-eq v0, v2, :cond_1

    sget-object v2, Ll/i;->b:Ll/i;

    if-ne v0, v2, :cond_9

    :cond_1
    iput-object v0, p0, Ll/g;->c:Ll/i;

    iput-object v1, p0, Ll/g;->b:Ll/i;

    goto/16 :goto_1

    :pswitch_1
    iget-boolean v0, p0, Ll/g;->H:Z

    if-nez v0, :cond_3

    iget v0, p0, Ll/g;->g:I

    sget-object v1, Ll/l;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_3

    iget v0, p0, Ll/g;->d:I

    iget v1, p0, Ll/g;->h:I

    if-le v0, v1, :cond_2

    iput v0, p0, Ll/g;->h:I

    :cond_2
    sget-object v0, Ll/i;->g:Ll/i;

    iput-object v0, p0, Ll/g;->b:Ll/i;

    sget-object v0, Ll/h;->j:Ll/h;

    iget-object v1, p0, Ll/g;->a:Lx/k;

    invoke-interface {v1, v0}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    :cond_3
    iget v0, p0, Ll/g;->g:I

    add-int/2addr v0, v2

    iput v0, p0, Ll/g;->g:I

    invoke-virtual {p0}, Ll/g;->k()V

    goto/16 :goto_1

    :pswitch_2
    iget-object v0, p0, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ll/a;

    iget-boolean v4, v4, Ll/a;->f:Z

    if-eqz v4, :cond_4

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    check-cast v3, Ll/a;

    if-eqz v3, :cond_6

    invoke-virtual {p0}, Ll/g;->j()V

    goto/16 :goto_1

    :cond_6
    iget v0, p0, Ll/g;->D:F

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_7

    goto/16 :goto_1

    :cond_7
    iget-boolean v0, p0, Ll/g;->r:Z

    if-eqz v0, :cond_8

    iget v0, p0, Ll/g;->e:I

    if-lez v0, :cond_8

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ll/g;->e:I

    iget-object v0, p0, Ll/g;->m:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Ll/g;->m:Ljava/util/ArrayList;

    new-instance v3, Ll/c;

    iget-object v4, p0, Ll/g;->o:Ll/m;

    iget v5, v4, Ll/m;->a:F

    iget v4, v4, Ll/m;->b:F

    const/4 v6, 0x2

    int-to-float v6, v6

    div-float/2addr v4, v6

    sub-float/2addr v5, v4

    const/high16 v4, 0x40c00000    # 6.0f

    add-float/2addr v5, v4

    invoke-direct {v3, v5, v1}, Ll/c;-><init>(FZ)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Ll/g;->m:Ljava/util/ArrayList;

    new-instance v3, Ll/c;

    iget-object v5, p0, Ll/g;->o:Ll/m;

    iget v7, v5, Ll/m;->a:F

    iget v5, v5, Ll/m;->b:F

    div-float/2addr v5, v6

    add-float/2addr v5, v7

    sub-float/2addr v5, v4

    invoke-direct {v3, v5, v1}, Ll/c;-><init>(FZ)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    const v0, 0x3e6147ae    # 0.22f

    iput v0, p0, Ll/g;->D:F

    iget-object v0, p0, Ll/g;->a:Lx/k;

    sget-object v1, Ll/h;->e:Ll/h;

    invoke-interface {v0, v1}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_8
    iget-boolean v0, p0, Ll/g;->s:Z

    if-eqz v0, :cond_9

    iget v0, p0, Ll/g;->e:I

    if-lez v0, :cond_9

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ll/g;->e:I

    iget-object v0, p0, Ll/g;->m:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Ll/g;->m:Ljava/util/ArrayList;

    new-instance v3, Ll/c;

    iget-object v4, p0, Ll/g;->o:Ll/m;

    iget v4, v4, Ll/m;->a:F

    invoke-direct {v3, v4, v2}, Ll/c;-><init>(FZ)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    const v0, 0x3eb33333    # 0.35f

    iput v0, p0, Ll/g;->D:F

    iget-object v0, p0, Ll/g;->a:Lx/k;

    sget-object v1, Ll/h;->e:Ll/h;

    invoke-interface {v0, v1}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1

    :pswitch_3
    invoke-virtual {p0}, Ll/g;->j()V

    goto :goto_1

    :pswitch_4
    invoke-virtual {p0, v2, v1}, Ll/g;->o(IZ)V

    :cond_9
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public final b()V
    .locals 2

    :goto_0
    iget v0, p0, Ll/g;->d:I

    iget v1, p0, Ll/g;->C:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Ll/g;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ll/g;->f:I

    add-int/lit16 v1, v1, 0xfa0

    iput v1, p0, Ll/g;->C:I

    sget-object v0, Ll/h;->h:Ll/h;

    iget-object v1, p0, Ll/g;->a:Lx/k;

    invoke-interface {v1, v0}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 7

    iget-boolean v0, p0, Ll/g;->w:Z

    const/4 v1, 0x2

    const/high16 v2, 0x43f10000    # 482.0f

    iget-object v3, p0, Ll/g;->o:Ll/m;

    if-eqz v0, :cond_1

    iget v0, v3, Ll/m;->a:F

    const/4 v4, 0x0

    cmpg-float v4, v0, v4

    if-gez v4, :cond_0

    add-float/2addr v0, v2

    iput v0, v3, Ll/m;->a:F

    :cond_0
    iget v0, v3, Ll/m;->a:F

    cmpl-float v4, v0, v2

    if-lez v4, :cond_2

    sub-float/2addr v0, v2

    iput v0, v3, Ll/m;->a:F

    goto :goto_0

    :cond_1
    iget v0, v3, Ll/m;->a:F

    iget v4, v3, Ll/m;->b:F

    int-to-float v5, v1

    div-float v6, v4, v5

    div-float/2addr v4, v5

    sub-float/2addr v2, v4

    invoke-static {v0, v6, v2}, LB/d;->h(FFF)F

    move-result v0

    iput v0, v3, Ll/m;->a:F

    :cond_2
    :goto_0
    iget-object v0, p0, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v2, "iterator(...)"

    invoke-static {v0, v2}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v4, "next(...)"

    invoke-static {v2, v4}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ll/a;

    iget-boolean v4, v2, Ll/a;->f:Z

    if-eqz v4, :cond_3

    iget v4, v3, Ll/m;->a:F

    iget v5, v2, Ll/a;->g:F

    add-float/2addr v4, v5

    iput v4, v2, Ll/a;->a:F

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v4, 0x41b80000    # 23.0f

    int-to-float v5, v1

    div-float/2addr v4, v5

    const v5, 0x441e8000    # 634.0f

    sub-float/2addr v5, v4

    iget v4, v2, Ll/a;->e:F

    sub-float/2addr v5, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    iput v5, v2, Ll/a;->b:F

    goto :goto_1

    :cond_4
    return-void
.end method

.method public final d()V
    .locals 2

    const/4 v0, 0x0

    iput-object v0, p0, Ll/g;->p:Ll/n;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ll/g;->q:Z

    iput-boolean v0, p0, Ll/g;->r:Z

    iput-boolean v0, p0, Ll/g;->s:Z

    iput-boolean v0, p0, Ll/g;->t:Z

    iput-boolean v0, p0, Ll/g;->w:Z

    const/4 v0, 0x0

    iput v0, p0, Ll/g;->u:F

    iput v0, p0, Ll/g;->v:F

    iget-object v0, p0, Ll/g;->o:Ll/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, 0x42ae0000    # 87.0f

    iput v1, v0, Ll/m;->b:F

    return-void
.end method

.method public final f(Ll/b;)V
    .locals 7

    iget-boolean v0, p1, Ll/b;->f:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Ll/b;->d:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p1, Ll/b;->f:Z

    iget-object v0, p0, Ll/g;->n:Ljava/util/ArrayList;

    new-instance v1, Ll/e;

    iget v2, p1, Ll/b;->a:I

    iget v3, p1, Ll/b;->b:I

    invoke-direct {v1, v2, v3}, Ll/e;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Ll/g;->d:I

    iget p1, p1, Ll/b;->e:I

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr p1, v0

    iput p1, p0, Ll/g;->d:I

    sget-object p1, Ll/h;->c:Ll/h;

    iget-object v0, p0, Ll/g;->a:Lx/k;

    invoke-interface {v0, p1}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ll/g;->b()V

    int-to-float p1, v2

    const v0, 0x4240cccd    # 48.2f

    mul-float/2addr p1, v0

    const v0, 0x41c0cccd    # 24.1f

    add-float/2addr p1, v0

    int-to-float v0, v3

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    add-float/2addr v0, v1

    const/high16 v1, 0x41500000    # 13.0f

    add-float/2addr v0, v1

    iget-object v1, p0, Ll/g;->G:Lz/f;

    invoke-virtual {v1}, Lz/e;->b()F

    move-result v2

    const v3, 0x3ca3d70a    # 0.02f

    cmpg-float v3, v2, v3

    iget-object v4, p0, Ll/g;->k:Ljava/util/ArrayList;

    const/4 v5, 0x3

    if-gez v3, :cond_1

    iget v3, p0, Ll/g;->F:I

    const/4 v6, 0x2

    if-ge v3, v6, :cond_1

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v3, v5, :cond_1

    iget v1, p0, Ll/g;->F:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ll/g;->F:I

    new-instance v1, Ll/d;

    sget-object v2, Ll/n;->d:Ll/n;

    invoke-direct {v1, p1, v0, v2}, Ll/d;-><init>(FFLl/n;)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const v3, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, v5, :cond_2

    new-instance v2, Ll/d;

    sget-object v3, Ll/g;->I:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Lz/e;->d(I)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll/n;

    invoke-direct {v2, p1, v0, v1}, Ll/d;-><init>(FFLl/n;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public final g()Z
    .locals 2

    iget v0, p0, Ll/g;->A:F

    iget v1, p0, Ll/g;->u:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final h()Z
    .locals 3

    iget-object v0, p0, Ll/g;->i:Ljava/util/ArrayList;

    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll/a;

    iget-boolean v1, v1, Ll/a;->f:Z

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_2
    :goto_0
    return v2
.end method

.method public final i(Ll/b;)V
    .locals 5

    iget-boolean v0, p1, Ll/b;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Ll/b;->d:Z

    sget-object v1, Ll/h;->b:Ll/h;

    iget-object v2, p0, Ll/g;->a:Lx/k;

    if-eqz v0, :cond_1

    invoke-interface {v2, v1}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    iget-boolean v0, p0, Ll/g;->t:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    iput-boolean v0, p0, Ll/g;->t:Z

    iget-object v0, p0, Ll/g;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll/b;

    iget-boolean v2, v1, Ll/b;->f:Z

    if-eqz v2, :cond_2

    iget v2, v1, Ll/b;->a:I

    iget v3, p1, Ll/b;->a:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_2

    iget v2, v1, Ll/b;->b:I

    iget v4, p1, Ll/b;->b:I

    sub-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v3, :cond_2

    invoke-virtual {p0, v1}, Ll/g;->f(Ll/b;)V

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    iget v0, p1, Ll/b;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Ll/b;->c:I

    if-gtz v0, :cond_5

    invoke-virtual {p0, p1}, Ll/g;->f(Ll/b;)V

    goto :goto_1

    :cond_5
    invoke-interface {v2, v1}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method public final j()V
    .locals 9

    iget v0, p0, Ll/g;->E:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Ll/g;->z:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    iget v2, p0, Ll/g;->g:I

    int-to-float v2, v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x437f0000    # 255.0f

    add-float/2addr v2, v3

    iget v3, p0, Ll/g;->B:F

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v4

    add-float/2addr v3, v2

    const/high16 v2, 0x43d70000    # 430.0f

    cmpl-float v4, v3, v2

    if-lez v4, :cond_1

    move v3, v2

    :cond_1
    iget-object v2, p0, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v4, "iterator(...)"

    invoke-static {v2, v4}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "next(...)"

    invoke-static {v4, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ll/a;

    iget-boolean v5, v4, Ll/a;->f:Z

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    iput-boolean v5, v4, Ll/a;->f:Z

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    float-to-double v7, v3

    mul-double/2addr v5, v7

    double-to-float v5, v5

    iput v5, v4, Ll/a;->c:F

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v5, v7

    double-to-float v5, v5

    iput v5, v4, Ll/a;->d:F

    goto :goto_0

    :cond_3
    iget-object v0, p0, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->b:Ll/i;

    if-ne v0, v1, :cond_4

    sget-object v0, Ll/i;->c:Ll/i;

    iput-object v0, p0, Ll/g;->b:Ll/i;

    :cond_4
    return-void
.end method

.method public final k()V
    .locals 7

    iget-boolean v0, p0, Ll/g;->H:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    sget-object v0, Ll/l;->a:Ljava/util/List;

    iget-object v0, p0, Ll/g;->G:Lz/f;

    const-string v3, "rng"

    invoke-static {v0, v3}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Ll/l;->c:Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Ll/l;->a:Ljava/util/List;

    const-string v4, "<this>"

    invoke-static {v3, v4}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, LB/c;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-direct {v4, v1, v3, v2}, LB/a;-><init>(III)V

    instance-of v3, v4, Ljava/util/Collection;

    if-eqz v3, :cond_0

    check-cast v4, Ljava/util/Collection;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_1

    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, LB/a;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    move-object v5, v4

    check-cast v5, LB/b;

    iget-boolean v6, v5, LB/b;->c:Z

    if-eqz v6, :cond_1

    invoke-virtual {v5}, LB/b;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    :goto_2
    if-lez v4, :cond_2

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v0, v5}, Lz/e;->d(I)I

    move-result v5

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v4, v6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    :cond_2
    sput-object v3, Ll/l;->c:Ljava/util/ArrayList;

    :cond_3
    sget-object v0, Ll/l;->a:Ljava/util/List;

    sget-object v3, Ll/l;->c:Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-interface {v3, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll/k;

    invoke-static {v0}, Ll/l;->b(Ll/k;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_3

    :cond_4
    sget-object v0, Ll/l;->a:Ljava/util/List;

    iget v0, p0, Ll/g;->g:I

    sget-object v3, Ll/l;->b:Ljava/util/List;

    sub-int/2addr v0, v2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-static {v0, v1, v4}, LB/d;->i(III)I

    move-result v0

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll/k;

    invoke-static {v0}, Ll/l;->b(Ll/k;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Ll/g;->j:Ljava/util/List;

    iget-object v0, p0, Ll/g;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ll/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ll/g;->m:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Ll/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    iget-object v0, p0, Ll/g;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p0}, Ll/g;->d()V

    const/4 v0, 0x0

    iput v0, p0, Ll/g;->B:F

    iput v1, p0, Ll/g;->F:I

    invoke-virtual {p0}, Ll/g;->n()V

    sget-object v0, Ll/i;->b:Ll/i;

    iput-object v0, p0, Ll/g;->b:Ll/i;

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final l(F)V
    .locals 2

    iget-object v0, p0, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->c:Ll/i;

    if-eq v0, v1, :cond_0

    sget-object v1, Ll/i;->b:Ll/i;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ll/g;->g()Z

    move-result v0

    if-eqz v0, :cond_1

    neg-float p1, p1

    :cond_1
    invoke-virtual {p0}, Ll/g;->h()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Ll/g;->z:F

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p1, v1

    add-float/2addr p1, v0

    const/high16 v0, 0x43520000    # 210.0f

    const/high16 v1, 0x43a50000    # 330.0f

    invoke-static {p1, v0, v1}, LB/d;->h(FFF)F

    move-result p1

    iput p1, p0, Ll/g;->z:F

    return-void

    :cond_2
    iget-object v0, p0, Ll/g;->o:Ll/m;

    iget v1, v0, Ll/m;->a:F

    add-float/2addr v1, p1

    iput v1, v0, Ll/m;->a:F

    invoke-virtual {p0}, Ll/g;->c()V

    return-void
.end method

.method public final m(F)V
    .locals 2

    iget-object v0, p0, Ll/g;->b:Ll/i;

    sget-object v1, Ll/i;->c:Ll/i;

    if-eq v0, v1, :cond_0

    sget-object v1, Ll/i;->b:Ll/i;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ll/g;->g()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x43f10000    # 482.0f

    sub-float p1, v0, p1

    :cond_1
    invoke-virtual {p0}, Ll/g;->h()Z

    move-result v0

    iget-object v1, p0, Ll/g;->o:Ll/m;

    if-eqz v0, :cond_2

    iget v0, v1, Ll/m;->a:F

    sub-float/2addr p1, v0

    iget v0, v1, Ll/m;->b:F

    div-float/2addr p1, v0

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, LB/d;->h(FFF)F

    move-result p1

    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x43870000    # 270.0f

    add-float/2addr p1, v0

    iput p1, p0, Ll/g;->z:F

    return-void

    :cond_2
    iput p1, v1, Ll/m;->a:F

    invoke-virtual {p0}, Ll/g;->c()V

    return-void
.end method

.method public final n()V
    .locals 8

    iget-object v0, p0, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    new-instance v7, Ll/a;

    iget-object v1, p0, Ll/g;->o:Ll/m;

    iget v2, v1, Ll/m;->a:F

    const/4 v1, 0x2

    int-to-float v1, v1

    const/high16 v3, 0x41b80000    # 23.0f

    div-float/2addr v3, v1

    const v1, 0x441e8000    # 634.0f

    sub-float/2addr v1, v3

    const/high16 v3, 0x40e00000    # 7.0f

    sub-float v3, v1, v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v4, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Ll/a;-><init>(FFFFZ)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/high16 v0, 0x43870000    # 270.0f

    iput v0, p0, Ll/g;->z:F

    const v0, 0x3e99999a    # 0.3f

    iput v0, p0, Ll/g;->E:F

    return-void
.end method

.method public final o(IZ)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ll/g;->d:I

    iput v0, p0, Ll/g;->e:I

    const/4 v0, 0x3

    iput v0, p0, Ll/g;->f:I

    iput-boolean p2, p0, Ll/g;->H:Z

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p2, Ll/l;->a:Ljava/util/List;

    sget-object p2, Ll/l;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p1, v0, p2}, LB/d;->i(III)I

    move-result v0

    :goto_0
    iput v0, p0, Ll/g;->g:I

    const/16 p1, 0xfa0

    iput p1, p0, Ll/g;->C:I

    invoke-virtual {p0}, Ll/g;->k()V

    return-void
.end method

.method public final p(F)V
    .locals 31

    move-object/from16 v1, p0

    iget-object v0, v1, Ll/g;->b:Ll/i;

    sget-object v2, Ll/i;->c:Ll/i;

    if-eq v0, v2, :cond_0

    sget-object v3, Ll/i;->b:Ll/i;

    if-eq v0, v3, :cond_0

    return-void

    :cond_0
    iget v3, v1, Ll/g;->A:F

    add-float v3, v3, p1

    iput v3, v1, Ll/g;->A:F

    iget v3, v1, Ll/g;->D:F

    const/4 v4, 0x0

    cmpl-float v5, v3, v4

    if-lez v5, :cond_1

    sub-float v3, v3, p1

    iput v3, v1, Ll/g;->D:F

    :cond_1
    iget v3, v1, Ll/g;->y:F

    cmpl-float v5, v3, v4

    if-lez v5, :cond_2

    sub-float v3, v3, p1

    iput v3, v1, Ll/g;->y:F

    :cond_2
    iget v3, v1, Ll/g;->E:F

    cmpl-float v5, v3, v4

    if-lez v5, :cond_3

    sub-float v3, v3, p1

    iput v3, v1, Ll/g;->E:F

    :cond_3
    if-eq v0, v2, :cond_4

    return-void

    :cond_4
    iget v0, v1, Ll/g;->B:F

    add-float v0, v0, p1

    iput v0, v1, Ll/g;->B:F

    iget-object v0, v1, Ll/g;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v2, "iterator(...)"

    invoke-static {v0, v2}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_5
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "next(...)"

    invoke-static {v2, v3}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ll/e;

    iget v3, v2, Ll/e;->c:F

    sub-float v3, v3, p1

    iput v3, v2, Ll/e;->c:F

    cmpg-float v2, v3, v4

    if-gtz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_6
    iget v0, v1, Ll/g;->A:F

    iget v2, v1, Ll/g;->v:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_7

    const v0, 0x3f0ccccd    # 0.55f

    goto :goto_1

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    iget-object v3, v1, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-string v5, "iterator(...)"

    invoke-static {v3, v5}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_8
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v7, 0x1

    const/high16 v9, 0x41b80000    # 23.0f

    const/4 v10, 0x2

    const v13, 0x441e8000    # 634.0f

    if-eqz v5, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const-string v15, "next(...)"

    invoke-static {v5, v15}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ll/a;

    iget-boolean v15, v5, Ll/a;->f:Z

    if-nez v15, :cond_8

    mul-float v15, p1, v0

    invoke-static {v5}, Ll/g;->e(Ll/a;)V

    iget v14, v5, Ll/a;->c:F

    mul-float/2addr v14, v14

    iget v8, v5, Ll/a;->d:F

    mul-float/2addr v8, v8

    add-float/2addr v8, v14

    float-to-double v11, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v8, v11

    iget v11, v5, Ll/a;->e:F

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v12, v11

    mul-float/2addr v8, v15

    div-float/2addr v8, v12

    move-object/from16 v18, v3

    float-to-double v2, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    float-to-int v2, v2

    const/16 v3, 0x40

    invoke-static {v2, v7, v3}, LB/d;->i(III)I

    move-result v2

    int-to-float v3, v2

    div-float/2addr v15, v3

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v2, :cond_1d

    iget v8, v5, Ll/a;->a:F

    iget v12, v5, Ll/a;->c:F

    mul-float v16, v12, v15

    add-float v8, v16, v8

    iput v8, v5, Ll/a;->a:F

    iget v14, v5, Ll/a;->b:F

    iget v6, v5, Ll/a;->d:F

    mul-float/2addr v6, v15

    add-float/2addr v6, v14

    iput v6, v5, Ll/a;->b:F

    sub-float/2addr v8, v11

    cmpg-float v6, v8, v4

    if-gez v6, :cond_9

    iput v11, v5, Ll/a;->a:F

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iput v6, v5, Ll/a;->c:F

    :cond_9
    iget v6, v5, Ll/a;->a:F

    add-float/2addr v6, v11

    const/high16 v8, 0x43f10000    # 482.0f

    cmpl-float v6, v6, v8

    if-lez v6, :cond_a

    sub-float v6, v8, v11

    iput v6, v5, Ll/a;->a:F

    iget v6, v5, Ll/a;->c:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    neg-float v6, v6

    iput v6, v5, Ll/a;->c:F

    :cond_a
    iget v6, v5, Ll/a;->b:F

    sub-float/2addr v6, v11

    cmpg-float v6, v6, v4

    if-gez v6, :cond_b

    iput v11, v5, Ll/a;->b:F

    iget v6, v5, Ll/a;->d:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    iput v6, v5, Ll/a;->d:F

    :cond_b
    iget v6, v5, Ll/a;->d:F

    cmpl-float v6, v6, v4

    if-lez v6, :cond_11

    iget v6, v5, Ll/a;->b:F

    add-float/2addr v6, v11

    iget-object v12, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-float v14, v10

    div-float v20, v9, v14

    sub-float v21, v13, v20

    cmpl-float v6, v6, v21

    if-ltz v6, :cond_11

    iget v6, v5, Ll/a;->b:F

    sub-float/2addr v6, v11

    add-float v20, v13, v20

    cmpg-float v6, v6, v20

    if-gtz v6, :cond_11

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->a()F

    move-result v20

    sub-float v20, v20, v11

    cmpl-float v6, v6, v20

    if-ltz v6, :cond_c

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->b()F

    move-result v20

    add-float v20, v20, v11

    cmpg-float v6, v6, v20

    if-gtz v6, :cond_c

    iget v6, v12, Ll/m;->a:F

    goto :goto_4

    :cond_c
    iget-boolean v6, v1, Ll/g;->w:Z

    if-eqz v6, :cond_e

    invoke-virtual {v12}, Ll/m;->a()F

    move-result v6

    cmpg-float v6, v6, v4

    if-gez v6, :cond_d

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->a()F

    move-result v20

    add-float v20, v20, v8

    sub-float v20, v20, v11

    cmpl-float v6, v6, v20

    if-ltz v6, :cond_d

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->b()F

    move-result v20

    add-float v20, v20, v8

    add-float v20, v20, v11

    cmpg-float v6, v6, v20

    if-gtz v6, :cond_d

    iget v6, v12, Ll/m;->a:F

    add-float/2addr v6, v8

    goto :goto_4

    :cond_d
    invoke-virtual {v12}, Ll/m;->b()F

    move-result v6

    cmpl-float v6, v6, v8

    if-lez v6, :cond_e

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->a()F

    move-result v20

    sub-float v20, v20, v8

    sub-float v20, v20, v11

    cmpl-float v6, v6, v20

    if-ltz v6, :cond_e

    iget v6, v5, Ll/a;->a:F

    invoke-virtual {v12}, Ll/m;->b()F

    move-result v20

    sub-float v20, v20, v8

    add-float v20, v20, v11

    cmpg-float v6, v6, v20

    if-gtz v6, :cond_e

    iget v6, v12, Ll/m;->a:F

    sub-float/2addr v6, v8

    goto :goto_4

    :cond_e
    const/high16 v6, 0x7fc00000    # Float.NaN

    :goto_4
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_11

    iget-boolean v8, v1, Ll/g;->q:Z

    if-eqz v8, :cond_f

    iput-boolean v7, v5, Ll/a;->f:Z

    iget v8, v5, Ll/a;->a:F

    sub-float/2addr v8, v6

    iget v6, v12, Ll/m;->b:F

    neg-float v12, v6

    div-float/2addr v12, v14

    div-float/2addr v6, v14

    invoke-static {v8, v12, v6}, LB/d;->h(FFF)F

    move-result v6

    iput v6, v5, Ll/a;->g:F

    iput v4, v5, Ll/a;->c:F

    iput v4, v5, Ll/a;->d:F

    sub-float v21, v21, v11

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v8, v21, v6

    iput v8, v5, Ll/a;->b:F

    const/high16 v6, 0x43870000    # 270.0f

    iput v6, v1, Ll/g;->z:F

    goto :goto_5

    :cond_f
    move-object v8, v12

    iget v12, v5, Ll/a;->a:F

    sub-float/2addr v12, v6

    iget v6, v8, Ll/m;->b:F

    div-float/2addr v6, v14

    div-float/2addr v12, v6

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v8, -0x40800000    # -1.0f

    invoke-static {v12, v8, v6}, LB/d;->h(FFF)F

    move-result v8

    float-to-double v6, v8

    const-wide/high16 v22, 0x404e000000000000L    # 60.0

    mul-double v6, v6, v22

    const-wide v22, 0x4070e00000000000L    # 270.0

    add-double v6, v6, v22

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    iget v8, v1, Ll/g;->g:I

    int-to-float v8, v8

    const/high16 v14, 0x40800000    # 4.0f

    mul-float/2addr v8, v14

    const/high16 v14, 0x437f0000    # 255.0f

    add-float/2addr v8, v14

    iget v14, v1, Ll/g;->B:F

    const/high16 v16, 0x3fc00000    # 1.5f

    mul-float v14, v14, v16

    add-float/2addr v14, v8

    const/high16 v8, 0x43d70000    # 430.0f

    cmpl-float v16, v14, v8

    if-lez v16, :cond_10

    move v14, v8

    :cond_10
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v22

    float-to-double v12, v14

    mul-double v9, v22, v12

    double-to-float v8, v9

    iput v8, v5, Ll/a;->c:F

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v12

    double-to-float v6, v6

    iput v6, v5, Ll/a;->d:F

    sub-float v6, v21, v11

    iput v6, v5, Ll/a;->b:F

    :goto_5
    sget-object v6, Ll/h;->a:Ll/h;

    iget-object v7, v1, Ll/g;->a:Lx/k;

    invoke-interface {v7, v6}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v21, v0

    goto/16 :goto_d

    :cond_11
    const/high16 v8, -0x40800000    # -1.0f

    iget-object v6, v1, Ll/g;->j:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    move v9, v4

    move v10, v9

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ll/b;

    iget-boolean v13, v12, Ll/b;->f:Z

    if-eqz v13, :cond_13

    iget v13, v12, Ll/b;->a:I

    int-to-float v13, v13

    const v14, 0x4240cccd    # 48.2f

    mul-float/2addr v13, v14

    iget v14, v12, Ll/b;->b:I

    int-to-float v14, v14

    const/high16 v16, 0x41d00000    # 26.0f

    mul-float v14, v14, v16

    add-float/2addr v14, v4

    iget v4, v5, Ll/a;->a:F

    move/from16 v21, v0

    const v17, 0x4240cccd    # 48.2f

    add-float v0, v13, v17

    invoke-static {v4, v13, v0}, LB/d;->h(FFF)F

    move-result v0

    iget v4, v5, Ll/a;->b:F

    add-float v13, v14, v16

    invoke-static {v4, v14, v13}, LB/d;->h(FFF)F

    move-result v4

    iget v13, v5, Ll/a;->a:F

    sub-float v0, v13, v0

    iget v13, v5, Ll/a;->b:F

    sub-float v4, v13, v4

    mul-float v13, v0, v0

    mul-float v14, v4, v4

    add-float/2addr v14, v13

    mul-float v13, v11, v11

    cmpl-float v13, v14, v13

    if-gtz v13, :cond_12

    float-to-double v13, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v13, v13

    sub-float v14, v11, v13

    cmpl-float v13, v14, v8

    if-lez v13, :cond_12

    move v9, v0

    move v10, v4

    move-object v7, v12

    move v8, v14

    :cond_12
    :goto_7
    move/from16 v0, v21

    const/4 v4, 0x0

    goto :goto_6

    :cond_13
    move/from16 v21, v0

    goto :goto_7

    :cond_14
    move/from16 v21, v0

    if-nez v7, :cond_15

    goto/16 :goto_d

    :cond_15
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float v0, v11, v0

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v4

    sub-float v4, v11, v4

    const/4 v6, 0x0

    cmpg-float v8, v9, v6

    if-nez v8, :cond_17

    cmpg-float v8, v10, v6

    if-nez v8, :cond_17

    iget v0, v5, Ll/a;->c:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v4, v5, Ll/a;->d:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v0, v0, v4

    if-lez v0, :cond_16

    iget v0, v5, Ll/a;->c:F

    neg-float v0, v0

    iput v0, v5, Ll/a;->c:F

    goto :goto_c

    :cond_16
    iget v0, v5, Ll/a;->d:F

    neg-float v0, v0

    iput v0, v5, Ll/a;->d:F

    goto :goto_c

    :cond_17
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v6, v6, v8

    if-lez v6, :cond_1a

    const/4 v6, 0x0

    cmpl-float v4, v9, v6

    if-lez v4, :cond_18

    iget v6, v5, Ll/a;->c:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    goto :goto_8

    :cond_18
    iget v6, v5, Ll/a;->c:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    neg-float v6, v6

    :goto_8
    iput v6, v5, Ll/a;->c:F

    iget v6, v5, Ll/a;->a:F

    if-lez v4, :cond_19

    goto :goto_9

    :cond_19
    neg-float v0, v0

    :goto_9
    add-float/2addr v6, v0

    iput v6, v5, Ll/a;->a:F

    goto :goto_c

    :cond_1a
    const/4 v0, 0x0

    cmpl-float v6, v10, v0

    if-lez v6, :cond_1b

    iget v0, v5, Ll/a;->d:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    goto :goto_a

    :cond_1b
    iget v0, v5, Ll/a;->d:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    neg-float v0, v0

    :goto_a
    iput v0, v5, Ll/a;->d:F

    iget v0, v5, Ll/a;->b:F

    if-lez v6, :cond_1c

    goto :goto_b

    :cond_1c
    neg-float v4, v4

    :goto_b
    add-float/2addr v0, v4

    iput v0, v5, Ll/a;->b:F

    :goto_c
    invoke-virtual {v1, v7}, Ll/g;->i(Ll/b;)V

    :goto_d
    add-int/lit8 v3, v3, 0x1

    move/from16 v0, v21

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/high16 v9, 0x41b80000    # 23.0f

    const/4 v10, 0x2

    const v13, 0x441e8000    # 634.0f

    goto/16 :goto_3

    :cond_1d
    move/from16 v21, v0

    iget v0, v5, Ll/a;->b:F

    iget v2, v5, Ll/a;->e:F

    sub-float/2addr v0, v2

    const v2, 0x442d8000    # 694.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1e

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->remove()V

    :cond_1e
    move-object/from16 v3, v18

    move/from16 v0, v21

    const/4 v4, 0x0

    goto/16 :goto_2

    :cond_1f
    iget-object v0, v1, Ll/g;->i:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, v1, Ll/g;->f:I

    add-int/lit8 v0, v0, -0x1

    iput v0, v1, Ll/g;->f:I

    invoke-virtual/range {p0 .. p0}, Ll/g;->d()V

    iget-object v0, v1, Ll/g;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Ll/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Ll/g;->m:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_0
    iget-object v0, v1, Ll/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    iget-object v0, v1, Ll/g;->n:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Ll/g;->a:Lx/k;

    sget-object v2, Ll/h;->f:Ll/h;

    invoke-interface {v0, v2}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, v1, Ll/g;->f:I

    if-gtz v0, :cond_21

    sget-object v0, Ll/i;->e:Ll/i;

    iput-object v0, v1, Ll/g;->b:Ll/i;

    iget v0, v1, Ll/g;->d:I

    iget v2, v1, Ll/g;->h:I

    if-le v0, v2, :cond_20

    iput v0, v1, Ll/g;->h:I

    :cond_20
    iget-object v0, v1, Ll/g;->a:Lx/k;

    sget-object v2, Ll/h;->i:Ll/h;

    invoke-interface {v0, v2}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_21
    invoke-virtual/range {p0 .. p0}, Ll/g;->n()V

    sget-object v0, Ll/i;->b:Ll/i;

    iput-object v0, v1, Ll/g;->b:Ll/i;

    :goto_e
    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_22
    iget-object v0, v1, Ll/g;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v2, "iterator(...)"

    invoke-static {v0, v2}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_23
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "next(...)"

    invoke-static {v2, v3}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ll/d;

    iget v3, v2, Ll/d;->b:F

    const/high16 v4, 0x42f00000    # 120.0f

    mul-float v4, v4, p1

    add-float/2addr v4, v3

    iput v4, v2, Ll/d;->b:F

    const v3, 0x442d8000    # 694.0f

    cmpl-float v5, v4, v3

    if-lez v5, :cond_24

    const/4 v5, 0x0

    iput-boolean v5, v2, Ll/d;->d:Z

    goto :goto_f

    :cond_24
    const/4 v5, 0x2

    int-to-float v6, v5

    const/high16 v7, 0x41800000    # 16.0f

    div-float/2addr v7, v6

    add-float/2addr v4, v7

    iget-object v8, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v8, 0x41b80000    # 23.0f

    div-float v9, v8, v6

    const v10, 0x441e8000    # 634.0f

    sub-float v13, v10, v9

    cmpl-float v4, v4, v13

    if-ltz v4, :cond_23

    iget v4, v2, Ll/d;->b:F

    sub-float/2addr v4, v7

    iget-object v7, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x441e8000    # 634.0f

    add-float v13, v7, v9

    cmpg-float v4, v4, v13

    if-gtz v4, :cond_23

    iget v4, v2, Ll/d;->a:F

    const/high16 v9, 0x42200000    # 40.0f

    div-float/2addr v9, v6

    add-float/2addr v4, v9

    iget-object v6, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v6}, Ll/m;->a()F

    move-result v6

    cmpl-float v4, v4, v6

    if-ltz v4, :cond_23

    iget v4, v2, Ll/d;->a:F

    sub-float/2addr v4, v9

    iget-object v6, v1, Ll/g;->o:Ll/m;

    invoke-virtual {v6}, Ll/m;->b()F

    move-result v6

    cmpg-float v4, v4, v6

    if-gtz v4, :cond_23

    const/4 v4, 0x0

    iput-boolean v4, v2, Ll/d;->d:Z

    iget-object v2, v2, Ll/d;->c:Ll/n;

    iget v4, v1, Ll/g;->d:I

    add-int/lit8 v4, v4, 0x32

    iput v4, v1, Ll/g;->d:I

    iget-object v4, v2, Ll/n;->a:Ljava/lang/String;

    iput-object v4, v1, Ll/g;->x:Ljava/lang/String;

    const/high16 v4, 0x3fc00000    # 1.5f

    iput v4, v1, Ll/g;->y:F

    sget-object v6, Ll/h;->d:Ll/h;

    iget-object v9, v1, Ll/g;->a:Lx/k;

    invoke-interface {v9, v6}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Ll/g;->b()V

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/high16 v6, 0x41000000    # 8.0f

    packed-switch v2, :pswitch_data_0

    new-instance v0, Lf/b;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_0
    iget v2, v1, Ll/g;->f:I

    const/4 v10, 0x1

    add-int/2addr v2, v10

    iput v2, v1, Ll/g;->f:I

    sget-object v2, Ll/h;->h:Ll/h;

    invoke-interface {v9, v2}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f

    :pswitch_1
    const/4 v10, 0x1

    iget v2, v1, Ll/g;->A:F

    add-float/2addr v2, v6

    iput v2, v1, Ll/g;->u:F

    goto/16 :goto_f

    :pswitch_2
    const/4 v10, 0x1

    iput-boolean v10, v1, Ll/g;->w:Z

    goto/16 :goto_f

    :pswitch_3
    const/4 v10, 0x1

    iget v2, v1, Ll/g;->A:F

    add-float/2addr v2, v6

    iput v2, v1, Ll/g;->v:F

    goto/16 :goto_f

    :pswitch_4
    const/4 v10, 0x1

    iput-boolean v10, v1, Ll/g;->t:Z

    goto/16 :goto_f

    :pswitch_5
    iget-object v2, v1, Ll/g;->i:Ljava/util/ArrayList;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_25
    :goto_10
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_26

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ll/a;

    iget-boolean v11, v11, Ll/a;->f:Z

    const/4 v12, 0x1

    xor-int/2addr v11, v12

    if-eqz v11, :cond_25

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_26
    const/4 v12, 0x1

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_27

    goto/16 :goto_f

    :cond_27
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    const-wide/high16 v10, 0x403e000000000000L    # 30.0

    if-ne v9, v12, :cond_28

    const-wide/high16 v13, -0x3fc2000000000000L    # -30.0

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Double;

    move-result-object v9

    invoke-static {v9}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    goto :goto_11

    :cond_28
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const-string v10, "singletonList(...)"

    invoke-static {v9, v10}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_11
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_29
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ll/a;

    iget v13, v11, Ll/a;->c:F

    mul-float/2addr v13, v13

    iget v14, v11, Ll/a;->d:F

    mul-float/2addr v14, v14

    add-float/2addr v14, v13

    float-to-double v13, v14

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v13, v13

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_12
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_29

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v19

    iget v15, v11, Ll/a;->d:F

    float-to-double v3, v15

    iget v15, v11, Ll/a;->c:F

    move-object/from16 v21, v6

    float-to-double v5, v15

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    add-double/2addr v5, v3

    new-instance v3, Ll/a;

    iget v4, v11, Ll/a;->a:F

    iget v15, v11, Ll/a;->b:F

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    float-to-double v7, v13

    move/from16 v30, v13

    mul-double v12, v19, v7

    double-to-float v12, v12

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v5, v7

    double-to-float v5, v5

    const/16 v29, 0x0

    move-object/from16 v24, v3

    move/from16 v25, v4

    move/from16 v26, v15

    move/from16 v27, v12

    move/from16 v28, v5

    invoke-direct/range {v24 .. v29}, Ll/a;-><init>(FFFFZ)V

    invoke-static {v3}, Ll/g;->e(Ll/a;)V

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v21

    move/from16 v13, v30

    const v3, 0x442d8000    # 694.0f

    const/high16 v4, 0x3fc00000    # 1.5f

    const/4 v5, 0x2

    const v7, 0x441e8000    # 634.0f

    const/high16 v8, 0x41b80000    # 23.0f

    goto :goto_12

    :cond_2a
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_f

    :pswitch_6
    const/4 v2, 0x1

    iput-boolean v2, v1, Ll/g;->s:Z

    const/4 v3, 0x0

    iput-boolean v3, v1, Ll/g;->r:Z

    iput-boolean v3, v1, Ll/g;->q:Z

    iget v4, v1, Ll/g;->e:I

    add-int/lit8 v4, v4, 0xa

    iput v4, v1, Ll/g;->e:I

    goto/16 :goto_f

    :pswitch_7
    const/4 v2, 0x1

    const/4 v3, 0x0

    iput-boolean v2, v1, Ll/g;->r:Z

    iput-boolean v3, v1, Ll/g;->s:Z

    iput-boolean v3, v1, Ll/g;->q:Z

    iget v4, v1, Ll/g;->e:I

    add-int/lit8 v4, v4, 0x19

    iput v4, v1, Ll/g;->e:I

    goto/16 :goto_f

    :pswitch_8
    const/4 v2, 0x1

    const/4 v3, 0x0

    iput-boolean v2, v1, Ll/g;->q:Z

    iput-boolean v3, v1, Ll/g;->r:Z

    iput-boolean v3, v1, Ll/g;->s:Z

    goto/16 :goto_f

    :pswitch_9
    sget-object v2, Ll/n;->c:Ll/n;

    iput-object v2, v1, Ll/g;->p:Ll/n;

    iget-object v2, v1, Ll/g;->o:Ll/m;

    const/high16 v3, 0x43040000    # 132.0f

    iput v3, v2, Ll/m;->b:F

    invoke-virtual/range {p0 .. p0}, Ll/g;->c()V

    goto/16 :goto_f

    :cond_2b
    iget-object v0, v1, Ll/g;->k:Ljava/util/ArrayList;

    new-instance v2, Ll/f;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ll/f;-><init>(I)V

    invoke-static {v0, v2}, Lp/n;->p(Ljava/util/ArrayList;Lx/k;)V

    iget-object v2, v1, Ll/g;->m:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_1
    iget-object v0, v1, Ll/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    xor-int/2addr v0, v3

    if-eqz v0, :cond_2c

    iget-object v0, v1, Ll/g;->l:Ljava/util/ArrayList;

    iget-object v3, v1, Ll/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, v1, Ll/g;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_13

    :catchall_1
    move-exception v0

    goto/16 :goto_18

    :cond_2c
    :goto_13
    monitor-exit v2

    iget-object v0, v1, Ll/g;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v2, "iterator(...)"

    invoke-static {v0, v2}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2d
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "next(...)"

    invoke-static {v2, v3}, Ly/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ll/c;

    iget v3, v2, Ll/c;->b:F

    const/high16 v4, 0x43fa0000    # 500.0f

    mul-float v4, v4, p1

    iget-boolean v5, v2, Ll/c;->c:Z

    if-eqz v5, :cond_2e

    const v5, 0x3fcccccd    # 1.6f

    goto :goto_15

    :cond_2e
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_15
    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iput v3, v2, Ll/c;->b:F

    const/high16 v4, -0x3e600000    # -20.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2f

    const/4 v3, 0x0

    iput-boolean v3, v2, Ll/c;->d:Z

    goto :goto_14

    :cond_2f
    iget-object v3, v1, Ll/g;->j:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_30
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll/b;

    iget-boolean v5, v4, Ll/b;->f:Z

    if-eqz v5, :cond_30

    iget v5, v4, Ll/b;->a:I

    int-to-float v5, v5

    const v6, 0x4240cccd    # 48.2f

    mul-float/2addr v5, v6

    iget v6, v4, Ll/b;->b:I

    int-to-float v6, v6

    const/high16 v7, 0x41d00000    # 26.0f

    mul-float/2addr v6, v7

    const/4 v7, 0x0

    add-float/2addr v6, v7

    iget v8, v2, Ll/c;->a:F

    cmpl-float v9, v8, v5

    if-ltz v9, :cond_30

    const v9, 0x4240cccd    # 48.2f

    add-float/2addr v5, v9

    cmpg-float v5, v8, v5

    if-gtz v5, :cond_30

    iget v5, v2, Ll/c;->b:F

    cmpl-float v8, v5, v6

    if-ltz v8, :cond_30

    const/high16 v8, 0x41d00000    # 26.0f

    add-float/2addr v6, v8

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_30

    invoke-virtual {v1, v4}, Ll/g;->i(Ll/b;)V

    iget-boolean v4, v2, Ll/c;->c:Z

    if-nez v4, :cond_30

    const/4 v4, 0x0

    iput-boolean v4, v2, Ll/c;->d:Z

    goto :goto_14

    :cond_31
    iget-object v0, v1, Ll/g;->l:Ljava/util/ArrayList;

    new-instance v2, Ll/f;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ll/f;-><init>(I)V

    invoke-static {v0, v2}, Lp/n;->p(Ljava/util/ArrayList;Lx/k;)V

    iget-object v0, v1, Ll/g;->j:Ljava/util/List;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_32

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    goto :goto_16

    :cond_32
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll/b;

    iget-boolean v3, v2, Ll/b;->f:Z

    if-eqz v3, :cond_33

    iget-boolean v2, v2, Ll/b;->d:Z

    if-nez v2, :cond_33

    goto :goto_17

    :cond_34
    :goto_16
    sget-object v0, Ll/i;->d:Ll/i;

    iput-object v0, v1, Ll/g;->b:Ll/i;

    iget v0, v1, Ll/g;->d:I

    add-int/lit8 v0, v0, 0x64

    iput v0, v1, Ll/g;->d:I

    iget-object v0, v1, Ll/g;->a:Lx/k;

    sget-object v2, Ll/h;->g:Ll/h;

    invoke-interface {v0, v2}, Lx/k;->a(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Ll/g;->b()V

    :goto_17
    return-void

    :goto_18
    monitor-exit v2

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
