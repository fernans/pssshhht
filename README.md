# pssshhht

pssshhht is an Adobe AIR / ActionScript 3 prototype for an iOS and Android mobile app built around sending "pssshhht" nudges between contacts. It includes local session storage, contact and picker integration, camera/photo handling, geolocation and push notifications, plus the original FLA/SWF sources, packaged builds and third-party SDK references used during development.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some values (including push-service credentials and private service endpoints) may have been edited or removed. The original iOS signing material (`ios_certs/`) is excluded from publication; you must supply your own credentials and keys to rebuild the app.

## Requirements / How to run

- Language: ActionScript 3; AIR application descriptor for Adobe AIR 16.0.
- Toolchain: Adobe Flash Professional/Animate or Flash Builder with AIR SDK 16.0. iOS/Android packaging requires the matching platform SDKs (Xcode for iOS, Android SDK for Android).
- Bundled dependencies: `greensock.swc`, `PushNotification.ane` (Pushwoosh), `ContactEditor.ane` / `ContactEditor_armv7.ane`, the `jp.shichiseki.exif` EXIF reader, and the native extension sources under `refs/`.
- Entry points: `dev/pss.fla` (FLA source) and `dev/Pss.as` (document class), with `dev/pss-app.xml` as the AIR descriptor. Publish `pss.swf`, then package it with `adt` or Flash Builder for the target platform.
- Replace the redacted Pushwoosh/app identifiers and backend URLs with your own before building a working push-enabled client.

## Disclaimer

This software is provided without any warranty of any kind. No liability is accepted for errors, data loss or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

## Notes

The `refs/` folder contains third-party SDK samples and libraries kept for reference; their original licenses and attribution remain with their respective owners. IDE-local Xcode user data and iOS signing material are excluded through `.gitignore`.

---

# pssshhht

pssshhht es un prototipo en Adobe AIR / ActionScript 3 de una aplicación móvil para iOS y Android centrada en enviar "pssshhht" entre contactos. Incluye almacenamiento local de sesión, integración con contactos y selectores, acceso a cámara/fotos, geolocalización y notificaciones push, además de las fuentes FLA/SWF originales, compilados y referencias a SDK de terceros utilizadas durante el desarrollo.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas (por ejemplo, credenciales de servicios push y URLs privadas de backend). El material original de firma de iOS (`ios_certs/`) se excluye de la publicación; deberás proporcionar tus propias credenciales y claves para reconstruir la app.

## Requisitos / Cómo ejecutar

- Lenguaje: ActionScript 3; descriptor de aplicación AIR para Adobe AIR 16.0.
- Herramientas: Adobe Flash Professional/Animate o Flash Builder con AIR SDK 16.0. Para empaquetar para iOS/Android se necesitan los SDK de plataforma correspondientes (Xcode para iOS, Android SDK para Android).
- Dependencias incluidas: `greensock.swc`, `PushNotification.ane` (Pushwoosh), `ContactEditor.ane` / `ContactEditor_armv7.ane`, el lector EXIF `jp.shichiseki.exif` y las fuentes de extensiones nativas en `refs/`.
- Puntos de entrada: `dev/pss.fla` (fuente FLA) y `dev/Pss.as` (clase de documento), con `dev/pss-app.xml` como descriptor AIR. Publica `pss.swf` y empaquétalo con `adt` o Flash Builder para la plataforma de destino.
- Sustituye los identificadores de Pushwoosh/de la app y las URLs de backend redactadas por los tuyos antes de compilar un cliente con push funcional.

## Aviso

No se presta ningún tipo de garantía ni responsabilidad por su uso, ante posibles errores o daños que puedan producir.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

## Notas

La carpeta `refs/` contiene muestras y bibliotecas de SDK de terceros conservadas como referencia; sus licencias y atribuciones originales siguen perteneciendo a sus respectivos autores. Los datos locales de usuario de Xcode y el material de firma de iOS se excluyen mediante `.gitignore`.
