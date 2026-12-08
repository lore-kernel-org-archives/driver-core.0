Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720659;
	b=B7CxXHoic+8jNqJ9oVTGkwh6yw/eUsCoRfaNJYGBMC5XhzYgfptfFKZ5iglaPr28YfJO
	 +tRzukjC11sqIUQZjl4f6sjo7//GGDREJuoMvH/MLAvaAZR14mwwz/DqadOdWtDDCOjnT
	 4DEfQSwRMaLOWZkRjuprssXoeR/jroFl2dC7iGR4OHihcxCHjmcMRJAWPngHZexXyz+hH
	 9NRdqmUQjrv9b4lX9hNtcTyGsnWn1yqcHzAGWdufDfuwjT1jQlJZXV3IdgPgy84/fKjY1
	 YBcU0+nyZQ8almcpIdAQ+eeKuqMU5ayG4PRkYEhmgbHSqwkFI8OZvwssKFF7lBqQMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
	b=pIa0ksZa+rsSyx8nNUPOjJCYCFIhYp35YWpK8P6X4+aG0G+r8N3NlNO2FsmqiySCAsda
	 O78DEuKskUnUMta0jaAd6myQ/7fxXD33LbaHPukdPoJmZGVaMYm338oeMiLwT1Mz6mkdB
	 Gfblhn+7xHfdX8FpjkXgZa4N4LyISwoZDYP9u400TxoMbHM/pkUpK07eGohzqXY6wSPsN
	 bVp8cb8dIW61xcnnGfumQa3Q0q4nqscRZj26tCrrvAptEVfad+gCtYSdsTm8CuTBwKCKJ
	 92oI8Two41lt8Sj62iRgytBFIwbjClhW3cDp61/AHwXy337BoA6o2OVLeodeJI7753A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SbVXLB3Y;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C106606A68E
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C106606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SbVXLB3Y
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5101fd59e3so451812066b.0
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 01:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796720657; x=1797325457; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
        b=SbVXLB3Yg1ySMRFjIW6C5FwUkYLn3oPiK9keo+nChMwylCjUn5woPZqSQGzRYrn295
         XD+Hlsmz03jVR7W1KQx2AhTXXKXKKfXWbfHDHHEG8LQtJOcBgWBOUiE468DTl9JhIyJe
         bEDobWKkW6uj3/wK99B2MYbaI1Hl/CaMYt4SJW9GDcenvXzI3d++jL+eU83waz2S3EHU
         fy/RQf0Ys06AUZBcWNT+tvfbb32wosb9OH2BiPpbwLla6hG4hznF3auWYZ/PA4FodUFF
         4A6zeBkJVDEKYBOd7aYeYgmjE72mjD3aKK41NqHjYpqieK8S34dckiKdIs8nBmCvTzKJ
         xzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720657; x=1797325457;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
        b=QYCAEB9oYeDH435XVB2yHSh0HZa9T72SQMo8tXkYQmv2MpBEXwSDN+8vaqDTouSfCx
         U/tUmB63E20PIo+x/mfBM/gFWyJKobPgsu4FEQTd8/pk79XbNYHM2yVx6ZNpx9ClRgic
         df/kN88Ywin1Yv8GS0yrXEpZnK/H5gXhV/d8qeNXGkUDBwyG0/rHuoP7kdrd3y/cMTRa
         pOrPWQ50idv9FTdMpLtbBq/VVzTOfIq/tNMj9zHTIE4ZOKxs35xkMFpFmIbMKa0CqVp2
         hnj4IRslXxcRjXYDlmx/som5rqXOufrNEdLf3ZXOcpg7E/P5pDxXEDLlpMc3piruOFca
         MgSw==
X-Forwarded-Encrypted: i=1; AL+hErEkfsPj/5kNRS1ovb5ciq32QBgIBZbvGOSCtVzorfjmWqbwYMFyjdFAk8CyDGop8w2FP9yzAZIc+ArD0A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yXCAa7SWh+rhNMeB87srRRZiLUQSa4cwFX/g9jLjkUEKF40+Y
	8GfQ14esZ2miNYCbL7M33lx5P25Ppq7FCI8nDNFDbNvvQhY99O+2KuplVIBg70QU5LvQvlxakLf
	39OCzCDZW7c9ENNE6Aw==
X-Received: from wrpt7.prod.google.com ([2002:adf:f607:0:b0:48d:f22e:ef1f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c4a:b0:c52:7015:5e88 with SMTP id a640c23a62f3a-c52701563b2mr513986466b.33.1796720656596;
 Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Date: Tue, 08 Dec 2026 09:04:07 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAbIF2sC/x3MQQqEMAxG4atI1gZsUalzFXHRxl8NgiMNyIB49
 ykuv8V7NxmywuhT3ZRxqen3KHB1RbLFYwXrXEy+8b3zTeAZV4ZxFIEZywbZue1C8IO4FFKiUp4 Zi/7e6zg9zx/pZ4DsZQAAAA==
X-Change-Id: 20261208-devres-access-check-458829c1b8bb
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3067; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=TpVXJPRiu4DvztbkRWS49cxw8jCjwChgcSEkrPydal4=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrF8gKRUokY+BvSdz4yIO5NGTu5AYF7pC9LP99x
 1ROEV6MCMGJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxfICgAKCRAEWL7uWMY5
 RujeD/4+ObUzdrUiQCEA74bl18VRLR1S1bczhEZcuGAjzX7grq6WGSclcNhEAcIekWsFfxRV3H/
 dqzr9feHionCVHoQcM+iOmbQ1NReiSWPvXyFcwM10cAVPsd+kUouF4suDlAbI8E7QmUMkVyLaXa
 u0ErDatttqVz3JqwNIYtXyephLVmACDjKIDDGyKoRE1vKD3v6IrdBOIq5Z1T+JMDcg1phCTMMFB
 R6szHkGaZKzexHAAkRuzRMMVDGHjr6wFKwfpinlnmEzYrw9xxzVHiT60V1kHb4ey33RFHfqMAHO
 ZyUZskJsl+5eDJ+Zfem4Tdj4Tpd9hmF8rr0e0jQ7qL1LmZcmNioS0K7ZYuKf8mkC99NZzU/BRnZ
 fxtMKBNHR+1Ry+2Gnf/SyJHPe9UU5nQRmoVXd+eSp4DN5ZccnMWMZTpv6IS7/S7jl7Y8ebKy155
 KSxITdeZrG1IwIu92jMaC8o9lJARjV/tLBn2b2bOEGE7Lb992Z8OPMikxGljabu9nLciz/4f42c
 6v6GD3fbPSGexl/sSwv1ffvC3poSESX04KobGl9yvOFYxzKkGDM/QGuFn0m00Mri3UL8vs0InWd
 nCm3+TnujYpsvegpjC9hriUQjXTg+cN9ASBkI9Z/4rww1S2RSVrhFKES5CFBsrsA0Mne9vmm3+N 75ka6mjYycBBlNw==
X-Mailer: b4 0.14.3
Message-ID: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
Subject: [PATCH] rust: devres: check that data is still valid in Devres::access()
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Christian Schrefl <chrisi.schrefl@gmail.com>, 
	driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

Devres::access() currently assumes that presenting a bound reference to
the same device guarantees the encapsulated data has not been revoked.
However, if the device is unbound (or probe fails) and later re-bound
while the Devres instance is still alive, the device pointer matches
even though the data has already been revoked, resulting in a
use-after-free. Thus, check that the underlying Revocable is still
available and return EINVAL if it has been revoked.

Cc: stable@vger.kernel.org
Fixes: f301cb978c06 ("rust: devres: implement Devres::access()")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/devres.rs    | 11 ++++++-----
 rust/kernel/revocable.rs |  5 +++++
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/devres.rs b/rust/kernel/devres.rs
index d2924aaae008..691394fda8f4 100644
--- a/rust/kernel/devres.rs
+++ b/rust/kernel/devres.rs
@@ -309,7 +309,7 @@ pub fn device(&self) -> &Device {
     /// # Errors
     ///
     /// An error is returned if `dev` does not match the same [`Device`] this [`Devres`] instance
-    /// has been created with.
+    /// has been created with, or if the encapsulated data has already been revoked.
     ///
     /// # Examples
     ///
@@ -335,13 +335,14 @@ pub fn device(&self) -> &Device {
     /// }
     /// ```
     pub fn access<'a>(&'a self, dev: &'a Device<Bound>) -> Result<&'a T> {
-        if self.dev.as_raw() != dev.as_raw() {
+        if self.dev.as_raw() != dev.as_raw() || !self.data().is_available() {
             return Err(EINVAL);
         }
 
-        // SAFETY: `dev` being the same device as the device this `Devres` has been created for
-        // proves that `self.data` hasn't been revoked and is guaranteed to not be revoked as long
-        // as `dev` lives; `dev` lives at least as long as `self`.
+        // SAFETY: `dev` matches `self.dev`, so `&'a Device<Bound>` prevents `self.dev` from
+        // unbinding for `'a`, and `&'a self` prevents `Devres::drop()` for `'a`. Thus, no
+        // revocation can occur between the `.is_available()` check and the end of `'a`, so
+        // `self.data()` has not been revoked and will remain available for `'a`.
         Ok(unsafe { self.data().access() })
     }
 
diff --git a/rust/kernel/revocable.rs b/rust/kernel/revocable.rs
index 0e55e2a0fb37..bc754ab3fc38 100644
--- a/rust/kernel/revocable.rs
+++ b/rust/kernel/revocable.rs
@@ -150,6 +150,11 @@ pub fn try_access_with<R, F: FnOnce(&T) -> R>(&self, f: F) -> Option<R> {
         self.try_access().map(|t| f(&*t))
     }
 
+    /// Returns whether the wrapped object is still available (i.e., has not been revoked).
+    pub(crate) fn is_available(&self) -> bool {
+        self.is_available.load(Relaxed)
+    }
+
     /// Directly access the revocable wrapped object.
     ///
     /// # Safety

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261208-devres-access-check-458829c1b8bb

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

