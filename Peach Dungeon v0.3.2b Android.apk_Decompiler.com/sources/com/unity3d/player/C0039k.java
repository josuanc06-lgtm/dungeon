package com.unity3d.player;

import android.hardware.camera2.CameraDevice;
import com.unity3d.player.a.AbstractC0019t;

/* JADX INFO: renamed from: com.unity3d.player.k, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0039k extends CameraDevice.StateCallback {
    public final /* synthetic */ C0047o a;

    public C0039k(C0047o c0047o) {
        this.a = c0047o;
    }

    @Override // android.hardware.camera2.CameraDevice.StateCallback
    public final void onOpened(CameraDevice cameraDevice) {
        this.a.b = cameraDevice;
        C0047o.D.release();
    }

    @Override // android.hardware.camera2.CameraDevice.StateCallback
    public final void onClosed(CameraDevice cameraDevice) {
        C0047o.D.release();
    }

    @Override // android.hardware.camera2.CameraDevice.StateCallback
    public final void onDisconnected(CameraDevice cameraDevice) {
        AbstractC0019t.Log(5, "Camera2: CameraDevice disconnected.");
        this.a.a(cameraDevice);
        C0047o.D.release();
    }

    @Override // android.hardware.camera2.CameraDevice.StateCallback
    public final void onError(CameraDevice cameraDevice, int i) {
        AbstractC0019t.Log(6, "Camera2: Error opening CameraDevice " + i);
        this.a.a(cameraDevice);
        C0047o.D.release();
    }
}
