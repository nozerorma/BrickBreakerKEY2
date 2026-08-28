.class public final enum Ll/h;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum a:Ll/h;

.field public static final enum b:Ll/h;

.field public static final enum c:Ll/h;

.field public static final enum d:Ll/h;

.field public static final enum e:Ll/h;

.field public static final enum f:Ll/h;

.field public static final enum g:Ll/h;

.field public static final enum h:Ll/h;

.field public static final enum i:Ll/h;

.field public static final enum j:Ll/h;

.field public static final synthetic k:[Ll/h;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Ll/h;

    const-string v1, "PADDLE_HIT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ll/h;->a:Ll/h;

    new-instance v1, Ll/h;

    const-string v2, "BRICK_HIT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ll/h;->b:Ll/h;

    new-instance v2, Ll/h;

    const-string v3, "BRICK_BREAK"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v2, Ll/h;->c:Ll/h;

    new-instance v3, Ll/h;

    const-string v4, "CAPSULE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Ll/h;->d:Ll/h;

    new-instance v4, Ll/h;

    const-string v5, "GUN"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v4, Ll/h;->e:Ll/h;

    new-instance v5, Ll/h;

    const-string v6, "LIFE_LOST"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Ll/h;->f:Ll/h;

    new-instance v6, Ll/h;

    const-string v7, "LEVEL_CLEAR"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v6, Ll/h;->g:Ll/h;

    new-instance v7, Ll/h;

    const-string v8, "EXTRA_LIFE"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Ll/h;->h:Ll/h;

    new-instance v8, Ll/h;

    const-string v9, "GAME_OVER"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v8, Ll/h;->i:Ll/h;

    new-instance v9, Ll/h;

    const-string v10, "WIN"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Ll/h;->j:Ll/h;

    filled-new-array/range {v0 .. v9}, [Ll/h;

    move-result-object v0

    sput-object v0, Ll/h;->k:[Ll/h;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ll/h;
    .locals 1

    const-class v0, Ll/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ll/h;

    return-object p0
.end method

.method public static values()[Ll/h;
    .locals 1

    sget-object v0, Ll/h;->k:[Ll/h;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ll/h;

    return-object v0
.end method
