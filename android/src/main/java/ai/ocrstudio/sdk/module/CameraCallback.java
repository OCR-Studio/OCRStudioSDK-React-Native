/*
  Copyright (c) 2024-2026, OCR Studio
  All rights reserved.
*/

package ai.ocrstudio.sdk.module;

public interface CameraCallback {
  void onInitialized();
  void onStarted();
  void onCanceled();
  void onRecognized();
  void onError(String message);
}
