.class public abstract Ll/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Ljava/util/List;

.field public static b:Ljava/util/List;

.field public static c:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lp/p;->a:Lp/p;

    sput-object v0, Ll/l;->a:Ljava/util/List;

    sput-object v0, Ll/l;->b:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ll/l;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public static final a(Ljava/util/ArrayList;Lp/a;Ly/e;Ly/e;)V
    .locals 2

    iget-boolean p2, p2, Ly/e;->a:Z

    if-eqz p2, :cond_0

    iget-object p2, p1, Lp/a;->b:Ljava/util/List;

    check-cast p2, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    new-instance p2, Ll/k;

    iget-object v0, p1, Lp/a;->b:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    iget-boolean v1, p3, Ly/e;->a:Z

    invoke-direct {p2, v0, v1}, Ll/k;-><init>(Ljava/util/List;Z)V

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    iput-object p0, p1, Lp/a;->b:Ljava/util/List;

    const/4 p0, 0x0

    iput-boolean p0, p3, Ly/e;->a:Z

    return-void
.end method

.method public static b(Ll/k;)Ljava/util/ArrayList;
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Ll/k;->a:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v3, v2, 0x1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0xa

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_3

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x31

    if-gt v8, v7, :cond_0

    const/16 v8, 0x3a

    if-ge v7, v8, :cond_0

    new-instance v8, Ll/b;

    add-int/lit8 v7, v7, -0x30

    invoke-direct {v8, v6, v2, v7, v1}, Ll/b;-><init>(IIIZ)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    const/16 v8, 0x58

    if-eq v7, v8, :cond_1

    const/16 v8, 0x78

    if-ne v7, v8, :cond_2

    :cond_1
    new-instance v7, Ll/b;

    const/4 v8, 0x1

    invoke-direct {v7, v6, v2, v8, v8}, Ll/b;-><init>(IIIZ)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    move v2, v3

    goto :goto_0

    :cond_4
    return-object v0
.end method
