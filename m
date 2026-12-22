Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921199;
	b=TGiUqkE5Zt/1WmGymN5xEGYVJrpVivQiq745umEiktxLdQQX2uIg7sCmFkTttSStPNkT
	 NL49mN0oH1huuQH2AQagSnt8KKNXJTJ9y15RoOnsy4xoe5YjGmLvik4Laaeidfd7GhXd3
	 E5h7QKLMJIP2u1xYhr0nX7/IQk60R5fJF4+Yl9zQtmVOPAG5mGBjJaQLhK5aXlqAcANe2
	 Fn8u8HErkwHnAPDKYomXqdYPAY7xjJ9RQwKXFYiXDukQP0hVqqJySR3YgA2etLsUgqrN4
	 /KDcTtsKDSsWUpxlr6l33xwGNA64dDi/uGZxStaYP9oFDIj9lCvxT0eaM2KSYjMyN0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
	b=4ln62Ea2KFM/fjaik9EGMp+PtYuV4tmw4nr4POHOL2y7SGto92XAN4RWo2PUzvr6JamW
	 yjHiZuk841unLzAQqNcs0VL8GI02A4WAXNY3hAAELSBdxIJb/b+qj3arbg/E0I/T+Xy9O
	 ak2KHdh66PzdDnG+Huq2SRbyG6N+gIPpu8UKnuWsht/I6ponZuu10Y1T2d7bJkZyfNT2B
	 NRcFdLRPmb50qr7fKF0krgmeiQk7TXMObT1c45bP/Q+GohfIXuYa0FbjXOwG7C5V7OdaF
	 sWDyt2zO3EZ9fiUTUB39ZUFBzp9sWUGu8ZxegJaKDMV38ugi5k3/ye8yl4u/4i7IEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjmnZpUL;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26CD606A334
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 06:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26CD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjmnZpUL
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92483006dbdso3551016d6.3
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 22:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921198; x=1798525998; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
        b=LjmnZpULMXz4Le+6a1E41vFWxyLGUlvbSLgU6Wmm/d7qx+KpAPbqn6owq9lKAcVTNI
         pZr4KKlOYMCa27PDd66RIEF/AqKIQl1ge5g9y5SLVvV5NBKoWmL4feg67gEKh7m/V306
         k6yDOeOmUzjzQvTiy7VcnJty9SBNpJGEtOLf7hfTonFcfd1MtUfQXlyWeQCMqmEHfLo1
         4Xqf4DwOTCjX0VJyYOTqex/ARBAbUdxWRgew9OJpA0H/rYhG9ZDS39iE67vOBRdQiKNp
         eD34PPCWC3r9gNiKYIjQPSeIek0c7ilMVZRpBoPFkZt7HFdicjmjUDNjoglj7ZXCcUkI
         U54A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921198; x=1798525998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oe5PWlyOfQeJq98DKIugvVCn1GYBXI/6eWI3EmUlxPA=;
        b=A5Q/ntyCj75j8WQ/XeNnyxAIBehu0ZDdEMnOnaKyoTeqWV+j18sYzFbQm6UFJ4N5Oe
         SzEx80GVqy5x/Av3mlwL4+Ivj979nExMtcHFRI2415EBQGeRl/uf7I27pkRYarR7wkdc
         Eu9vuQ+c73i3XfTvLmMPg9oBlJRvaST7KCZkvlPEqQUfyND37FcRFiW8SB2BKl1qpYrd
         r4OzcI5iOoJUdy+1TG9j7y3xKus/fvzRS8vS9F185kRBxhI1XB4DPRlrn0Br+O6AMw8+
         sPTt9XNXNkKbwnnKPqlPri+0PpiSS8sYLcMnr48GKYTmfCoreUysgKTu2nGjRhGXBRgO
         r1Jg==
X-Forwarded-Encrypted: i=1; AL+hErEESCuDPus6kJNbISNX/noRTGfAeKoKry//TDwKzkxFWeOsIDwPfJMkRzMgRnDMnjaqv37cpXtRrgdDBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGX4B71/X6dpDlItOirJCutwqONS5D6DDRKXkI+PZW83MtXHgBq
	Vs/1iBHrKrjf2yCPTChyf6zn1JFlVr3sQfH8qE1MpwKOdrAgUZk9RZg7
X-Gm-Gg: AZFdTZd60qeTM8BgWr545HXYuQ7CqOs3lXkWXPnQNtm7ry/1GK0wjzW37xSp1VFX23E
	Sd7WaYQyI0bH13oIxLFa6aQi0bbDBJXc0bG90puritLDULAPD6ZUCHC0LcM564KembrtjzRj6z6
	/Abp/IxNXQiU87Uvkubs/KiiJZGJBWpjPY8BNa8Ke4lG8Vu3L/0W4oIqQuzR+R5thBlt8vDPSdY
	8s+4GQmh2szKC2FqMTBTOBqR66OCK6N6YZ1f2Y3eY/q8usxqaiybATqMxUp7yG2RxDX+OPYhJdY
	XKFsr3twYjoQTobHqj+llyYZTaRtQdfx7/t7MdRLx6dJlkldF9Kjehqu9AmSIEQzRrunW1jA2vq
	Hy7uPO9dx50PHiJDfg1InGUaG1ntbj96VmL3qWcCPgWOG2Pik63XZCowTreNF7RTs+YWkx+23yo
	kqDNoG85MO0kvAxXkxtWBCObQns5dUYcl5X8HlKG1SeGXafu9jSXqlzZrLfRk39CA0ikkpTH/N+
	rqkZRT/DnU3fHw3XtQkHqDuqwZ440GTYeVcRXzn96RkNOzuD2+qvOOtdDVPMsT9mJnICrfRhlyC
	7qn0oXTvR9jgnxukxZUQFAd5QQvPDz2hOv0/y9nA5X3TJrJtpThlOYcJmVcrOrM9lsYCKhU=
X-Received: by 2002:ad4:5dc5:0:b0:924:7eaa:2db3 with SMTP id 6a1803df08f44-9249fc5d85fmr25014496d6.4.1797921197832;
        Mon, 21 Dec 2026 22:33:17 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm54363676d6.21.2026.12.21.22.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:33:17 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 01:33:10 -0500
Message-ID: <20261222063310.614883-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Resource::request_region() passes arbitrary resource flags to
__request_region(). This allows safe Rust code to incorrectly mark
non-RAM resources as System RAM.

Consequently, memremap() can return an invalid direct-map address.

Mask out flags other than IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE
to prevent callers from overriding the resource type.

Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/io/resource.rs | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
index 29771355cfce..78ead20bb06a 100644
--- a/rust/kernel/io/resource.rs
+++ b/rust/kernel/io/resource.rs
@@ -98,6 +98,9 @@ impl Resource {
     /// Exclusive access will be given and the region will be marked as busy.
     /// Further calls to [`Self::request_region`] will return [`None`] if
     /// the region, or a part of it, is already in use.
+    ///
+    /// Only `IORESOURCE_MUXED` and `IORESOURCE_EXCLUSIVE` are used.
+    /// All other flags are ignored, and the resource type is inherited from the parent.
     pub fn request_region(
         &self,
         start: PhysAddr,
@@ -105,6 +108,9 @@ pub fn request_region(
         name: CString,
         flags: Flags,
     ) -> Option<Region> {
+        let flags = flags.0
+            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSIVE) as c_ulong;
+
         // SAFETY:
         // - Safe as per the invariant of `Resource`.
         // - `__request_region` will store a reference to the name, but that is
@@ -116,7 +122,7 @@ pub fn request_region(
                 start,
                 size.into_raw(),
                 name.as_char_ptr(),
-                flags.0 as c_int,
+                flags as c_int,
             )
         };
 
-- 
2.47.3

