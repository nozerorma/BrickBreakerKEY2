.class public final enum Ll/n;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum c:Ll/n;

.field public static final enum d:Ll/n;

.field public static final synthetic e:[Ll/n;

.field public static final synthetic f:Lr/a;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Ll/n;

    const-string v1, "LONG"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v1, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    sput-object v0, Ll/n;->c:Ll/n;

    new-instance v1, Ll/n;

    const-string v4, "CATCH"

    invoke-direct {v1, v4, v3, v4, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v4, Ll/n;

    const-string v5, "GUN"

    const/4 v6, 0x2

    invoke-direct {v4, v5, v6, v5, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v5, Ll/n;

    const-string v6, "LASER"

    const/4 v7, 0x3

    invoke-direct {v5, v6, v7, v6, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v6, Ll/n;

    const-string v7, "MULTI"

    const/4 v8, 0x4

    invoke-direct {v6, v7, v8, v7, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v7, Ll/n;

    const-string v8, "BOMB"

    const/4 v9, 0x5

    invoke-direct {v7, v8, v9, v8, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v8, Ll/n;

    const-string v9, "SLOW"

    const/4 v10, 0x6

    invoke-direct {v8, v9, v10, v9, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v9, Ll/n;

    const-string v10, "WRAP"

    const/4 v11, 0x7

    invoke-direct {v9, v10, v11, v10, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v10, Ll/n;

    const-string v11, "FLIP"

    const/16 v12, 0x8

    invoke-direct {v10, v11, v12, v11, v2}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    new-instance v11, Ll/n;

    const-string v2, "EXTRA LIFE"

    const-string v12, "LIFE"

    const/16 v13, 0x9

    invoke-direct {v11, v12, v13, v2, v3}, Ll/n;-><init>(Ljava/lang/String;ILjava/lang/String;Z)V

    sput-object v11, Ll/n;->d:Ll/n;

    move-object v2, v4

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    filled-new-array/range {v0 .. v9}, [Ll/n;

    move-result-object v0

    sput-object v0, Ll/n;->e:[Ll/n;

    new-instance v1, Lr/a;

    invoke-direct {v1, v0}, Lr/a;-><init>([Ljava/lang/Enum;)V

    sput-object v1, Ll/n;->f:Lr/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Ll/n;->a:Ljava/lang/String;

    iput-boolean p4, p0, Ll/n;->b:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ll/n;
    .locals 1

    const-class v0, Ll/n;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ll/n;

    return-object p0
.end method

.method public static values()[Ll/n;
    .locals 1

    sget-object v0, Ll/n;->e:[Ll/n;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ll/n;

    return-object v0
.end method
