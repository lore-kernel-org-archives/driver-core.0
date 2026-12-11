Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995659;
	b=FlFGyVLgk4B5MCdMthTI7MdCRc4UrnuZCQk4NpFVT4341e0KoCBex4uxE1QgrkRzr1A8
	 09qNjwnIUUls4JTdFO17knxAxIDBuJkokK0A4LfK0HKIL1jJ+iVsvC70ACmcKEXea2Ttp
	 AE9/2ezTjxr9wjJKfx+7IS9h34L9lCZQbepW9orXY8XYnIn43kRpEZpYiVFXKgYa+EtcA
	 zTHtiYgWzM0Ns/3p2AEqgAGeRBYWL5JIZ5qOJfj6m6fyisfDJ+85MkZdgqr4S2S/K+2BE
	 Mow3THCmxY/+GhCkiORq0rOhp+WZH7F9bMs3SfOECpKSKmOkRqU4MMeWCUFlPlwtPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
	b=PbaRVg1AA8cIIbvGLkxK4WX+5YjEsACux1zV4MuxdazDbNpreJSTfw4kuQdIIrq18ENs
	 cj1bhXtXnmVt/rMGQtrJxIK5YkKV0nfDrcoiXXDgW07msA/UPW2iM9aI9odE/3BLCxxJc
	 SzNtsbq+Ryp2Q8YF0nRFEH78WY0DtGS8zRdE6PwZzKe1BnKOF067sTdq3bm1c6uaeipug
	 dgkPrX9tMtTqkhRaoVA6+n3FHb0dTBmce4mv2s6RcGvNYtw7YHYP8qomPx3cz74n07HRn
	 4qdLZF4XVV2nMin3ljEPpMhXBGveea1lZxCvpeeevj2XJMIAIjI7cIh4Bn4LqdCzD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1q4a1hY;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA17606A6AA
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 13:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA17606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1q4a1hY
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a68703d177so530291f8f.2
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 05:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995654; x=1797600454; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=E1q4a1hYYyLC3M6H50wRqxKljgWXVfCDcu4DHp9OWgPTzKKMvtj8g/RFNM645DfSSe
         OgoInqYt2+y27IjWj2QvukjXis9JDq9kJ3Dpm8kRk4MVQD3fZoc7/4JbWlidmwEbaIH1
         K67BClutz+Du4LwJr711K+4Yp3grF/p55sDy+3uK5VUWgMQ7ZRjTJEDJ0uKRfeTT2R2B
         3P+F1QlywcVCpXuHRpAkRxOJKiP7fvY5dUx7vNPZwfO4wfJstDcWoBnrBW/RK1I7S71/
         LBgBqj0bqeSCs4b4STc1P85bvG1Z4XsXdADI57FXF9pTR0dvxE9wvaWhPeH0c+3uAWrF
         Ctzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995654; x=1797600454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n88tul9/EHPXva6h2PGQ/Ac/mAsAamvr7V5bNZijczg=;
        b=zQDiEJ6HThV3pymwprPdXtVCsmniysedUHDczIX8oOXQg0lZZx3AwVPXkSoRSzHkPc
         nh+/P3cfP48MSqsXB3dfk8k+eG/8GeUxyy8arHk4lsDEVkhjURjYbYR0D80R9zsCfkp9
         CIuoPh7ARt7QZV1fEJV3ZBkeFl1J2sOAkFjCku3q4inr4QLLwzTw+RZT2RB1wD5kJjhI
         lTkXxvVFmMZKc7slHKs5+rzzXhvB8zoBCWTjnVAJW3aa51hgG1SVgBdkpWRHTQPwzf+W
         NNYmRO6j1E7Hf3UQVlczhJwv5Tg2ceEDFlge4iArRJaF6DNYWdc69iARE7cIfeza+5rz
         s81g==
X-Forwarded-Encrypted: i=1; AL+hErG9JN0dFonWj35OE8Januf+Cj0iHUJYb+IMHfD11mVsHxQWfUExTvjuMzubyrvyFevivq7S4dm1KA+2oQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFDe9yDhTKgPCQTl4HBspYbIhYyUzjfrLkeUn+CNKDfO5dzIWMw
	PaxT+xQeVpkhSyAnW+g0VuQhS9Gtgxw3vWfylVN/paMc2maLLan6H1f43gwuue37Iq/+U5k4jBc
	ok2scAbfY2Wew5EGevw==
X-Received: from wrxp17.prod.google.com ([2002:a05:6000:191:b0:48f:bf6b:c658])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:45d3:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4e33fcb9ea8mr2977098f8f.31.1796995653307;
 Fri, 11 Dec 2026 05:27:33 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:20 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1874; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=W6DCCgyJv10U2MSr8Lezm8L1RaoLDcj9ER5gqvIJX0M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pA2+HwpHKGx3BCrJSR5HcOXMs1GXIek8S/B
 a9jQeZjoUeJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 RqABD/0SJn2dkApFEHiYhhheive2CUqhVMAa8BSiupkBGuzTVg+q000LrTaVjm/FNF/b7j76qfr
 dPabCqPi5G/LmeGwJTN3ZdrkjPLkWzIiInTO1Q5AvIlJ4kNO+lHN261pcOfrb542JLNygqWVwfq
 03D69NH4P1N/5sDJvpvSQswGENScezx43ifTmgEnpRMXdjz//Sg2mrghotJrMVM3MhvZo41yK0H
 iDaC2vLt9v23cdr9q7zbDHdCkUjVsODDFwQHiVJZOvRW9Mv9bf3q2JlByMgACPLG7sIYEzAhy2L
 sJTZIobCqw/mkuPVFypDGpa5c4e/2r0zN1k/Uo/Y7oJv7IoEFka4z/V6vI+qTwtgf6EUQ2KxgnJ
 99K03KPT7n/1AtTrs2RORaNThQndinvM+RQwh0/cMGOmXqyXhIbupibCeZuXHBYxeENUSCfFrju
 ZDZAUFvYnoZPvYuoFewJ+arXmEQgF6admT9VIzRW8TGZileKY8b70eUxd7DXZ2m5Zos1UAjxwfB
 BsigcBwk7MKrCKUcuAgrwb4pKfvsTEwVtePiiYf3y+LrkuyuhOW+wG/DrxyTTlbeIk1NthISWsC
 9arUhvW7qCnZ+KorMe6lObIpZc62k1w19QHDn7IE6IPzDwHXg239Ju8x6wxFaRk8/Sy1KCf3Ge9 k6WbpD4NOrCNXAw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-2-c9f03cb01d5b@google.com>
Subject: [PATCH v5 2/5] rust: workqueue: restrict delayed work to global wqs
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
Link: https://lore.kernel.org/r/20250423-destroy-workqueue-flush-v1-1-3d74820780a5@google.com [1]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/workqueue.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index f7072dbbdf81..9baa28de87cd 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -302,8 +302,15 @@ pub fn enqueue<W, const ID: u64>(&self, w: W) -> W::EnqueueOutput
     ///
     /// This may fail if the work item is already enqueued in a workqueue.
     ///
+    /// This is only valid for global workqueues (with static lifetimes) because those are the only
+    /// ones that outlive all possible delayed work items.
+    ///
     /// The work item will be submitted using `WORK_CPU_UNBOUND`.
-    pub fn enqueue_delayed<W, const ID: u64>(&self, w: W, delay: Jiffies) -> W::EnqueueOutput
+    pub fn enqueue_delayed<W, const ID: u64>(
+        &'static self,
+        w: W,
+        delay: Jiffies,
+    ) -> W::EnqueueOutput
     where
         W: RawDelayedWorkItem<ID> + Send + 'static,
     {

-- 
2.56.1.987.g2ec0ab4260-goog

