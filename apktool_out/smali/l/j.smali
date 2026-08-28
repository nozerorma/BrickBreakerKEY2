.class public final synthetic Ll/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/k;


# instance fields
.field public final synthetic a:Ly/e;

.field public final synthetic b:Ly/e;

.field public final synthetic c:Lp/a;

.field public final synthetic d:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lp/a;Ly/e;Ly/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Ll/j;->a:Ly/e;

    iput-object p4, p0, Ll/j;->b:Ly/e;

    iput-object p2, p0, Ll/j;->c:Lp/a;

    iput-object p1, p0, Ll/j;->d:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, Ljava/lang/String;

    const-string v0, "raw"

    invoke-static {p1, v0}, Ly/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, LE/b;->t(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "LEVEL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Ll/j;->a:Ly/e;

    iget-object v2, p0, Ll/j;->b:Ly/e;

    iget-object v3, p0, Ll/j;->c:Lp/a;

    const/4 v4, 0x1

    if-eqz v0, :cond_2

    iget-object p1, p0, Ll/j;->d:Ljava/util/ArrayList;

    invoke-static {p1, v3, v1, v2}, Ll/l;->a(Ljava/util/ArrayList;Lp/a;Ly/e;Ly/e;)V

    iput-boolean v4, v1, Ly/e;->a:Z

    goto :goto_0

    :cond_2
    const-string v0, "ENDLESS_ONLY"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iput-boolean v4, v2, Ly/e;->a:Z

    goto :goto_0

    :cond_3
    iget-boolean v0, v1, Ly/e;->a:Z

    if-eqz v0, :cond_4

    iget-object v0, v3, Lp/a;->b:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x12

    if-ge v0, v1, :cond_4

    iget-object v0, v3, Lp/a;->b:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    const/16 v2, 0x2e

    invoke-static {p1, v1, v2}, LE/b;->q(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, LE/b;->s(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    sget-object p1, Lo/b;->a:Lo/b;

    return-object p1
.end method
