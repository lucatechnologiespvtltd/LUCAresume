# ResumeLuca Firebase Setup

## Firebase Console

1. Open the Firebase project `resumeluca`.
2. In Authentication, enable Email/Password and Google providers.
3. Add the Android SHA-1 and SHA-256 fingerprints for Google login.
4. Create a Firestore database and a Storage bucket.
5. Keep the Android package name as `com.example.resumeluca`.

The Android client config is stored at:

`android/app/google-services.json`

## Deploy Security Rules

Install and authenticate the Firebase CLI, then run from this directory:

```sh
firebase login
firebase use resumeluca
firebase deploy --only firestore:rules,firestore:indexes,storage
```

## Firestore Structure

User-owned data:

```text
users/{uid}
users/{uid}/resumes/{resumeId}
users/{uid}/subscription/current
```

Global template catalog:

```text
templates/{templateId}
```

Create these template documents:

```json
{
  "modern_free": {
    "name": "Modern",
    "premium": false,
    "thumbnail": "",
    "active": true
  },
  "simple_free": {
    "name": "Simple",
    "premium": false,
    "thumbnail": "",
    "active": true
  },
  "executive_premium": {
    "name": "Executive Pro",
    "premium": true,
    "thumbnail": "",
    "active": true
  },
  "creative_premium": {
    "name": "Creative Pro",
    "premium": true,
    "thumbnail": "",
    "active": true
  },
  "ats_pro_premium": {
    "name": "ATS Pro",
    "premium": true,
    "thumbnail": "",
    "active": true
  },
  "corporate_premium": {
    "name": "Corporate Pro",
    "premium": true,
    "thumbnail": "",
    "active": true
  }
}
```

## Razorpay

Create Razorpay orders and verify payment signatures on a trusted server or
Firebase Cloud Function. After verification, that backend may write:

```text
users/{uid}/subscription/current
```

with:

```json
{
  "plan": "premium",
  "expiryDate": "Firestore Timestamp",
  "isPremium": true
}
```

Never place the Razorpay key secret in the Flutter application.
