// See this file for the latest firebase-js-sdk version:
// https://github.com/firebase/flutterfire/blob/main/packages/firebase_core/firebase_core_web/lib/src/firebase_sdk_version.dart
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
    apiKey: "AIzaSyA7aGxAhPu7ePX0VoH4lsxJSet2eMYtPp4",
    authDomain: "AIzaSyA7aGxAhPu7ePX0VoH4lsxJSet2eMYtPp4",
    projectId: "gms-app-b24e4",
    storageBucket: "gms-app-b24e4.firebasestorage.app",
    messagingSenderId: "813128927600",
    appId: "1:813128927600:web:d6a96d0bb85fba2556a7b5",
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((message) => {
    console.log("onBackgroundMessage", message);
});
