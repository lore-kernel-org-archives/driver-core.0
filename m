Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026462;
	b=d77Th0HbrjECNg6l3jw5inIhYxPUvA3jYEFpndgJjgrwXIN7/cyKdbQoHsFKKRgYByZH
	 kXYTDi0NRNRMvDtkVzhwCJWHVfMOM1Hk5ajacqPYctzG8Y3zovupKqprW5JsaF6vdoVv2
	 27zXLz/qQ4nYrklG0eMYekYis1Pf39Fkr/+46wwtXdzCfooltoU2cB3vDCz820L65Ewes
	 c/3xPlyxMMNrI4FdQ03M4H6hPcmSROPDTxqhLH0K9Ey3BCvGNLpVL0A1YUqAYxDSAIdVj
	 1s9jPqyLdsvx4lIwVfT3Op9rrveOJP+wZVcA7MCr68BgAqx8OC/0yN/2vR0kVE3qAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
	b=0lhCjyes3j6WwtvmlppN15veOgiks1xY1TWFiLxSgAI03zPWLGZfFyPvCb7l9N7efhav
	 Kwqy6FFmfy36MycXQMyWkbvxd2DVMvmwp3tusMDYJx2a70LoCFYKxNSjWMx2raXpjZy4P
	 pJMT2+IwUwlM5Q0n87ElbVJJME+ungMoaSPu9UNeSMscfgkI9hUcsMdiGpIXU1B2miItM
	 cEsQlyaz2Z2cO0PNKoY8VUPkQiI7WpTlEHyq7BkmQVrvEJZpHaLYOz764dsyg6hlZ1b0m
	 Rj4j+nO1qAlxRm/trLU2nC8pOnTJnsihLtIfZ/DgHyccsBy+RXyBfegE6/sdCSNqozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgijNGhd;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDACD606A327
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 08:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDACD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgijNGhd
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94962d80d34so576789385a.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 00:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026461; x=1796631261; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
        b=DgijNGhdR3S780AIDj5HtcNpH7HPyJVncQ50X5Tp6JOHBKRj6yrU0Ps4lI0Qw85lZx
         3+xs+kahuadle5i/RuCw331I2enK9EPxnM30oXf82SSjk9tRCAa2dQrKYU6jbWWNHu3C
         +w1uFR8Q9cPsdtx5rSdbHzoLYgsD3PGtaZYMUFQRM1O6yYURm6j0JF37MowsGn6sGEj1
         fL9RXjtAouBaeIJAjzWctnNvyFrTTSbpUTe6Q7F+f96jgzU4oJ1Sdp0izUZP5f4DV15Z
         rB0rwPAl0r5SlCb49LsROYsZWSWGgLfJZnyPVsA82M0AutSjV1d6pdIzxSjuWf54M4Mk
         wPmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026461; x=1796631261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=84PQhD6EIBO6Ap7UihycCYpmr5MEaG4XidWBIZXO4GM=;
        b=s1gHTL/B52XOJp2bsjOKkLiiyW/wXdE3lh6teiZ+KhXk2QZQlEgdEsq+nQUaPhva59
         uymbWT3GpNDxBljW0MOma4Ps08x3NxdS2R2aJoqMI3XI7b9axGfeW4LR5a1rrRxAyA13
         aRcsc8HZLgO/5ZcCZRz8gqaXgU8Y+VyOEjTlrZoCrqGv2sfO0aNPhReo3WJAiZztVrCk
         9jWdSbafVX0APwDuQbMgtp/c6bYNw8rs/VVZ4TxuUEL2ne2j37lfgQsYjQJd5JoJxCtt
         QfhYzVddSdUQnRs4KCdTpMFSh9GC65LLt3bByHu4/uPUlBp7X6JqNfAXl+tXsT0TWnAA
         aXNw==
X-Forwarded-Encrypted: i=1; AL+hErFEhJaKOfW0+t8MYV8Z8XgsPKTWAYB/cy5uEc5+Q32mVBz2iUsEXvyP+MOSN6L9jBRUs7ZMcMdqfIXHgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z82bZkHkdXYFWHak0KheQumxHCG66YwHiYhd6qtnxyjeVh8izCL
	XOMmK41Io6V2QvSgtEu7u/6/YPfPVWKIdqTFQY0WK8TqWVQNd8yWpvYD
X-Gm-Gg: AZFdTZfWBsTsujk+2UxumpvheMUMhklCd187+DbtQWbJaPTqVvvK2ltsD3aTKpxLjoB
	yP9MIb+MsbkcYt8dCqJ2CE27W06yHyIM5miSOLUIkAIqNKqmqlatRr/3UC8IAZ8l3LR9fwsNgwD
	8QpEUj4DQSui2PMVmPYLF85i2nFWU78buqrUlQOlguhnI2UUGWEAqjPZv7AVTh/C7NXSMGeZRIv
	xX/V12YPg1zfv1cWdwHyQ4YgdCWxkEirhfhVISOzD1yLfJXBzpGdyZ4OEhnUqSJFxAaCcLqy9Ex
	WmUJu9j6a401HLfxcSNTfcQlNCdiW4xs+9MknD0qsThqK7Gs90MU7ErSAhhnCbRyvObcWE36kCS
	iWImsxWelcbeBGFHKve+EDt88JfAQ1JgKpO8mU2skuciQrO77w4pU5WWjxFF7TFVha2cua4a9ZY
	tjA+fieCsbsBh0cXd2fkuCbTXPeNufFchBsJ65VBmab72JekT3/4mnF4Dna7zE15eB5C27DKv6F
	DsIOjcAYPLRSAbKDxNuelM2LEpI+u5bgYUfIBDM53dV7PBAyJz9lLVyhCFhelYeYWjhmLdpxIpn
	SteH4HVCOAgybtJSKn8tyQqF0dZxJIw4+GscZb45Nr0FPOmrCnujSvYLDW/UN+BL1d69TYcIDu5
	efCzu63A+XdCuklaMSuX5hoHqWWToHSKbS0b0RhK34G/VVg==
X-Received: by 2002:a05:620a:29cd:b0:93a:2611:270f with SMTP id af79cd13be357-949ba9baae6mr5896277785a.13.1796026460871;
        Mon, 30 Nov 2026 00:14:20 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:20 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 1/2] rust: bitfield: added optional overlap argument for bitfield!
Date: Mon, 30 Nov 2026 03:13:57 -0500
Message-ID: <20261130081359.158313-2-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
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

Implement bit range overlap check inside bitfield!, set default to
true to stay the same as current implementation

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---
 rust/kernel/bitfield.rs | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d781753..9d9852a7fe 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -292,12 +292,12 @@
 macro_rules! bitfield {
     // Entry point defining the bitfield struct, its implementations and its field accessors.
     (
-        $(#[$attr:meta])* $vis:vis struct $name:ident($storage:ty) { $($fields:tt)* }
+        $(#[$attr:meta])* $vis:vis struct $name:ident($storage:ty $(, overlap = $overlap:literal)?) { $($fields:tt)* }
     ) => {
         $crate::bitfield!(@core
             $(#[$attr])* $vis $name $storage
         );
-        $crate::bitfield!(@fields $vis $name $storage { $($fields)* });
+        $crate::bitfield!(@fields $vis $name $storage $(, overlap = $overlap)? { $($fields)* });
     };
 
     // All rules below are helpers.
@@ -358,7 +358,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
 
     // Definitions requiring knowledge of individual fields: private and public field accessors,
     // and `Debug` implementation.
-    (@fields $vis:vis $name:ident $storage:ty {
+    (@fields $vis:vis $name:ident $storage:ty $(, overlap = $overlap:literal)? {
         $($(#[doc = $doc:expr])* $hi:literal:$lo:literal $field:ident
             $(?=> $try_into_type:ty)?
             $(=> $into_type:ty)?
@@ -379,6 +379,7 @@ impl $name {
         }
 
         $crate::bitfield!(@debug $name { $($field;)* });
+        $crate::bitfield!(@lohi_chk $name $storage $(, overlap = $overlap)? { $($field;)* });
     };
 
     // Private field accessors working with the exact `Bounded` type for the field.
@@ -554,6 +555,25 @@ fn fmt(&self, f: &mut ::kernel::fmt::Formatter<'_>) -> ::kernel::fmt::Result {
             }
         }
     };
+
+    (@lohi_chk $name:ident $storage:ty { $($field:ident;)* }) => {};
+    (@lohi_chk $name:ident $storage:ty, overlap = $overlap:literal { $($field:ident;)* }) => {
+        ::kernel::macros::paste!(
+        const _: () = {
+            let overlap: bool = $overlap;
+            if !overlap {
+                let masks: &[$storage] = &[$($name::[<$field:upper _MASK>]),*];
+                let mut used: $storage = 0;
+                let mut i = 0;
+                while i < masks.len() {
+                    ::core::assert!(used & masks[i] == 0, "bitfields overlap");
+                    used |= masks[i];
+                    i += 1;
+                }
+            }
+        };
+        );
+    };
 }
 
 #[cfg(CONFIG_RUST_BITFIELD_KUNIT_TEST)]
-- 
2.56.1

