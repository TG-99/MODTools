.class public interface abstract Lmv/pif/inject/IInjectProvider;
.super Ljava/lang/Object;
.source "IInjectProvider.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmv/pif/inject/IInjectProvider$Stub;,
        Lmv/pif/inject/IInjectProvider$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "eu.xiaomi.internal.inject.IInjectProvider"


# virtual methods
.method public abstract getFields(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lmv/pif/inject/FieldInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
