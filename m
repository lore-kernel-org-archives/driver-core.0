Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335860;
	b=Sav8gomwXhcezsiVmw1uft+rgWpNldDejhhA0xJxEp2pL5giEvP+xsavjP1B2Yxsksyi
	 E6q3Pwv/thjzNovc0DGHZmbIQhUtI0JrOozq6HR7KvIw7CzTxfeeIISzV+ba69/VooyCY
	 /UNHVnju/GIkqyJzhLpm4k4OyXJiV7/hXkTUvkgcp2Sy1ju/vXWuDle3dB2YzrWPpxE1H
	 ys2MBWpP8N0Jrvrym1WdN3j03N505qzY2HYOs1/+JM7WtOdKmqJwQVIwoA0Wa4/1QvShU
	 mS5kGY4VNaIesxJnGuGkuNk0MSbhe2Nd6STzyZUd66itDljLxpce/e4GjFxEI1/O0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
	b=uu33HhE4kFhubfrGiTs/vuCKEQLvecVt/j+MFzDx+DIHs1tdzW4ublO7Ow/x+/+8BoWZ
	 isA/quxO+IJona0Y+dpbJmum4MnlkcJX8SGe+m7Xi2Vg54JgHkGhC+Q7gXz0t5rgd34l8
	 YpwCBe/zy/amS6rMClL3dh9VlyYYcD2Vx+Z5tww1oDcvolFlQTgdET+o8X82cmLTJmZH3
	 jKHRbhGPiPbecVyDBgPahKj1ggHFmSUclLRPSJI4Id7WHNdb2Mxrj6oc65fBEGVKsr6t6
	 gCYPi72vY3OiVeTZMl4d2UqraRAvn96cCWtLqpMND25FYkhYX7HbsZR7A0+57lDO/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PvdBIs/X";
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59434606A691
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 11:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59434606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PvdBIs/X
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so5849925e9.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335858; x=1797940658; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
        b=PvdBIs/XDA+ymUsyaQqDzPCvdWfylf6ImGJV46FuMWxrSLNBBsu0TL0Ddsl8fQlLFQ
         3u8sUzkZyF6/QSOXt9DCNf4WhvalzGnyLPhe5hb0kbExnkHR2dx3keKdORqtVvislp++
         +7LrT9lHmoPAyG0+XyUbFreU1HKRQDxB96H0DbCQudlUgVPKmSZivxM9VmbNO0xmFohO
         YnSa7eiwdEXRhlyzKDkDCwAGY5hBystTC/nQzxMERxjcCmEx9NdWgMTP2fvAF6bYIC/I
         3suduHG73vL98A/DC07R5vMuu9QVyA5dp/TaA4AL91aBrVDSYq2tXPn4HJhfncKaRjb2
         /IQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335858; x=1797940658;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWu5ZcEdUmzM3K71m072ilAp82LdzM2ZQim6kOd3WI4=;
        b=XWm4dCjsWKfWlUofQJpeHy9o6lhcKbFFJG8ulw54Dkl81Av8O9g0cLiunh0KlXLLK9
         VMNKJtAR3myQU9xDlDMO9q0wG90npNRLKfX9+MJ7lGFyEcEWiZgfUtFQCx7S9W1PijPC
         cV/vsbtcfAzO3b9w7gTmWxMZnD0eviGSlexYlAjcRfnxkNDfu0L3dn2fsJiSKUp6R4/0
         7ZrLuOxw3d1JGNMQA+RA8c5W1Zv7Eg/p/JD7cHlS0OUpGyHqvf+95bZzfoFc1uyZffaQ
         k26wjlIcHqxKRuF+am3j+mUmlNbCwrb2h4RoZz5jR4oGOrt0MA+eIUaLZ71U1BbgaaxM
         rPLQ==
X-Forwarded-Encrypted: i=1; AL+hErE9MsW+Z8Tk/KGWOGap7GYq6qUCpxfThfaWg0/4QoBfQ+ig0RuyTLIkVrPUAFDC4MgrPmT+mTIfD59qXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH9uldi4ZHr1hLYiCB+hhW8l6iYNpTFA3xbmmQi1/91DX6E+F5Z
	Xh/u2sVFDsH4LL2VH4F/tBu+nRQcSoxM2mvxnbz9idW0Mwq+sOHuopEQl70okpdh/yDr2FclHqG
	mRP7ni4XWXPbcAOcahg==
X-Received: from wmlz7.prod.google.com ([2002:a05:600c:2207:b0:4a2:11fa:1981])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b04:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc3689ec10mr164521685e9.20.1797335857648;
 Tue, 15 Dec 2026 03:57:37 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:24 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1921; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=F4Xek9DKgvr9Hq8Rqibc0xIQPreGm7UQEmVzW8WWQts=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISstqv0gINxB1RbQdmDEfLtoL+k9EkgEETkQt
 2pooeOMKVWJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 Rp19D/0abVuqqMuklxalYWwHn302tn5pEOA+C0VGua7R3w+503GDAYEsl7cGHAwlBQ1tc+1Qr4K
 Kt9McWVJKlLQtcDHrXE6RxPyLUQpCAXI5w5yQlBVyDftn4c4yHAMtgLgmFDVz46USZPsXv0bQTW
 zKIL1U2UPgHgEVMrFm+j1Op5diPR+W+YWoCeJjAxGJm9QYKxrJ1FInVfn+RvpnJuPQRLA8HYFw0
 YKkfyBe0eogbiuftEvZ3KNvTIB4HTQ/DIUxmcJBg0QMlNmGWz6jGc9RBExywiQ+uOmR5on6cVR4
 hS0z8ySVaIAwPaXLlsr/sUyZNKxBSVOJMx5Bn+Lg1klUqDDtGfxUNJl9Y+3bCA61WOcDcik1Vvb
 6Wwy83I59MRd5/yolthO/VGSolJSAH9gB35q2+Vb79DyDGnOt/xg6CcEtG+e0YbX8/Y3h+vZHfN
 n4PJJdJlCTZs7t/F85sa9HXZIraG3I6+6ymLqD6zVtiKWt1kjkZMnFdOw9N9JroJHfDkSOQ3RW6
 ARp+58svoiluyDQ2BUq7MMLUGlDnOKSSUIrMN7DzWpQNdZnUd2+Z5b+C+oX7Smnj1dA+0ZVaQUn
 UIsORVrYnih3NTBNTp79UD7MggYWqinU9Aur8+Drl/MKVlvqTHL5A5UnwSRxw98jBTKYYvp2wL0 QOvp+qjhkPj4Ssw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-2-9143688862d7@google.com>
Subject: [PATCH v6 2/5] rust: workqueue: restrict delayed work to global wqs
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

When a workqueue is shut down, delayed work that is pending but not
scheduled does not get properly cleaned up, so it's not safe to use
`enqueue_delayed` on a workqueue that might be destroyed. To fix this,
restricted `enqueue_delayed` to static queues.

This may be fixed in the future by an approach along the lines of [1].

Cc: stable@vger.kernel.org
Fixes: 7c098cd5eaae ("workqueue: rust: add delayed work items")
Reviewed-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Danilo Krummrich <dakr@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Andreas Hindborg <a.hindborg@kernel.org>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Link: https://lore.kernel.org/r/20250423-destroy-workqueue-flush-v1-1-3d748=
20780a5@google.com [1]
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index f7072dbbdf81..9baa28de87cd 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -302,8 +302,15 @@ pub fn enqueue<W, const ID: u64>(&self, w: W) -> W::En=
queueOutput
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
     ///
+    /// This is only valid for global workqueues (with static lifetimes) b=
ecause those are the only
+    /// ones that outlive all possible delayed work items.
+    ///
     /// The work item will be submitted using `WORK_CPU_UNBOUND`.
-    pub fn enqueue_delayed<W, const ID: u64>(&self, w: W, delay: Jiffies) =
-> W::EnqueueOutput
+    pub fn enqueue_delayed<W, const ID: u64>(
+        &'static self,
+        w: W,
+        delay: Jiffies,
+    ) -> W::EnqueueOutput
     where
         W: RawDelayedWorkItem<ID> + Send + 'static,
     {

--=20
2.56.1.987.g2ec0ab4260-goog

