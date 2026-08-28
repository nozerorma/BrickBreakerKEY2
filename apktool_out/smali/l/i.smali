.class public final enum Ll/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum a:Ll/i;

.field public static final enum b:Ll/i;

.field public static final enum c:Ll/i;

.field public static final enum d:Ll/i;

.field public static final enum e:Ll/i;

.field public static final enum f:Ll/i;

.field public static final enum g:Ll/i;

.field public static final synthetic h:[Ll/i;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Ll/i;

    const-string v1, "TITLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ll/i;->a:Ll/i;

    new-instance v1, Ll/i;

    const-string v2, "SERVE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ll/i;->b:Ll/i;

    new-instance v2, Ll/i;

    const-string v3, "PLAYING"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Ll/i;->c:Ll/i;

    new-instance v3, Ll/i;

    const-string v4, "LEVEL_CLEAR"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Ll/i;->d:Ll/i;

    new-instance v4, Ll/i;

    const-string v5, "GAME_OVER"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Ll/i;->e:Ll/i;

    new-instance v5, Ll/i;

    const-string v6, "PAUSED"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Ll/i;->f:Ll/i;

    new-instance v6, Ll/i;

    const-string v7, "WIN"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, Ll/i;->g:Ll/i;

    filled-new-array/range {v0 .. v6}, [Ll/i;

    move-result-object v0

    sput-object v0, Ll/i;->h:[Ll/i;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ll/i;
    .locals 1

    const-class v0, Ll/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ll/i;

    return-object p0
.end method

.method public static values()[Ll/i;
    .locals 1

    sget-object v0, Ll/i;->h:[Ll/i;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ll/i;

    return-object v0
.end method
