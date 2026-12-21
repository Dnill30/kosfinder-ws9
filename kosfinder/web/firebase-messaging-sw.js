importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyAcgL-Gx1R3lkOxCvMQcXxoI3d4aQbH3As",
  authDomain: "kosfinder-ws9.firebaseapp.com",
  projectId: "kosfinder-ws9",
  storageBucket: "kosfinder-ws9.firebasestorage.app",
  messagingSenderId: "943472859034",
  appId: "1:943472859034:android:15226ca381a83193f90c23"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  console.log("Pesan diterima di background:", payload);
  self.registration.showNotification(payload.notification?.title ?? "KosFinder", {
    body: payload.notification?.body ?? "",
  });
});