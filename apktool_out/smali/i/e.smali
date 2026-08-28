.class public final Li/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final h:Ljava/util/List;

.field public static final i:Ljava/util/List;


# instance fields
.field public a:Li/f;

.field public b:I

.field public c:I

.field public d:I

.field public e:Z

.field public f:Ljava/lang/String;

.field public final g:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/high16 v2, 0x41880000    # 17.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Li/e;->h:Ljava/util/List;

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Li/e;->i:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Li/f;->a:Li/f;

    iput-object v0, p0, Li/e;->a:Li/f;

    const/4 v0, 0x1

    iput v0, p0, Li/e;->c:I

    const-string v0, ""

    iput-object v0, p0, Li/e;->f:Ljava/lang/String;

    const-string v0, "CUSTOMIZE"

    const-string v1, "LEADERBOARDS"

    const-string v2, "START GAME"

    const-string v3, "LEVEL SELECT"

    const-string v4, "ENDLESS MODE"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Li/e;->g:Ljava/util/List;

    return-void
.end method

.method public static d(I)[F
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/high16 v3, 0x43200000    # 160.0f

    if-eqz p0, :cond_1

    const/high16 v4, 0x440c0000    # 560.0f

    if-eq p0, v2, :cond_0

    new-array p0, v1, [F

    aput v3, p0, v0

    aput v4, p0, v2

    goto :goto_0

    :cond_0
    new-array p0, v1, [F

    const/high16 v1, 0x43e90000    # 466.0f

    aput v1, p0, v0

    aput v4, p0, v2

    goto :goto_0

    :cond_1
    new-array p0, v1, [F

    aput v3, p0, v0

    const/high16 v0, 0x43e30000    # 454.0f

    aput v0, p0, v2

    :goto_0
    return-object p0
.end method

.method public static f(F)I
    .locals 7

    const-string v0, "<this>"

    sget-object v1, Li/e;->h:Ljava/util/List;

    invoke-static {v1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LB/c;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-direct {v0, v4, v2, v3}, LB/a;-><init>(III)V

    invoke-virtual {v0}, LB/a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    check-cast v0, LB/b;

    iget-boolean v2, v0, LB/b;->c:Z

    if-nez v2, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, LB/b;->next()Ljava/lang/Object;

    move-result-object v2

    iget-boolean v3, v0, LB/b;->c:Z

    if-nez v3, :cond_1

    :goto_0
    move-object p0, v2

    goto :goto_1

    :cond_1
    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    sub-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    :cond_2
    invoke-virtual {v0}, LB/b;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float/2addr v5, p0

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v6

    if-lez v6, :cond_3

    move-object v2, v4

    move v3, v5

    :cond_3
    iget-boolean v4, v0, LB/b;->c:Z

    if-nez v4, :cond_2

    goto :goto_0

    :goto_1
    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_2

    :cond_4
    const/4 p0, 0x2

    :goto_2
    return p0
.end method

.method public static g(F)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Li/e;->f(F)I

    move-result p0

    add-int/lit8 v0, p0, 0x1

    const-string v1, "|"

    invoke-static {v1, v0}, LE/j;->p(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Li/e;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, p0

    add-int/lit8 v1, v1, -0x1

    const-string p0, "\u00b7"

    invoke-static {p0, v1}, LE/j;->p(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 5

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Li/e;->g:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lp/i;->o([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final b(Li/f;)V
    .locals 0

    iput-object p1, p0, Li/e;->a:Li/f;

    const/4 p1, 0x0

    iput p1, p0, Li/e;->b:I

    iput-boolean p1, p0, Li/e;->e:Z

    iput p1, p0, Li/e;->d:I

    return-void
.end method

.method public final c(III)V
    .locals 1

    iget v0, p0, Li/e;->c:I

    add-int/2addr v0, p1

    mul-int/lit8 p2, p2, 0x7

    add-int/2addr p2, v0

    const/4 p1, 0x1

    invoke-static {p2, p1, p3}, LB/d;->i(III)I

    move-result p1

    iput p1, p0, Li/e;->c:I

    return-void
.end method

.method public final e(I)V
    .locals 4

    iget-object v0, p0, Li/e;->a:Li/f;

    sget-object v1, Li/f;->a:Li/f;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_2

    iget v0, p0, Li/e;->b:I

    if-gt v0, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Li/e;->a()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Li/e;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    add-int/2addr v2, p1

    invoke-virtual {p0}, Li/e;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p0}, Li/e;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr p1, v0

    invoke-virtual {p0}, Li/e;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput p1, p0, Li/e;->b:I

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x4

    if-eq v0, v3, :cond_3

    const/4 v3, 0x5

    if-eq v0, v3, :cond_3

    goto :goto_1

    :cond_3
    move v2, v1

    goto :goto_1

    :cond_4
    iget-object v0, p0, Li/e;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v2, v0, 0x1

    :goto_1
    if-lez v2, :cond_5

    iget v0, p0, Li/e;->b:I

    add-int/2addr v0, p1

    add-int/2addr v0, v2

    rem-int/2addr v0, v2

    iput v0, p0, Li/e;->b:I

    :cond_5
    :goto_2
    return-void
.end method
