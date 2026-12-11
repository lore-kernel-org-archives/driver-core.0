Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995657;
	b=TcMfCUBouZfFYT1mh1Q4GGLyPVLhIyYXUsrcXIQvmcqdoT57vRuBruvGql9R6K09pX9Y
	 qBwKZzUmntRH2hcrwVvzda+LrwpFdB0hB4JloyNeja30roRNuuY68L1Gz+wqfX6oyb/9A
	 5eOEM/JRTuo535Ke8kU6IBqSYKfkNpxO5bwlhc82q9lyaATulmvkeOjZKnFt9xqPBwQNh
	 R4qNAexK0uhfwi9mAXfiVRbLE2SnIb/Ycn57+EI5hHNBDtsLrw/ng8QnJgD+uXH1eshCB
	 5CCdWv/8CNYlf8sT/TGjpnQ9eznKPzSVZvbYMBD/QbWt/mI2f76zoQdprXz5x9+hXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
	b=0EbAmPvsjZGtCJlOYJZ1SRw5/ArwLROrmIFPWiVO9oo1tVApATVPdnmd1omEfItfu7rn
	 sU3SnULGYWdH7hoZNDezmJDP858fHh+CdfCnJ/ANu4RK5SiK/L2nQWXHToNNA24rFpl5k
	 tPb3rL7HMlxp2VpAggUYQDjgArXaEvtzjs597rbe/b2eA0S6AAVP/rFhfqZsDSjpTfZqe
	 qAKvNeRhmW+6Fww/zYpMSR9ZUpw7o2iC+zqei3qUXztlPtGwJIG1/MT6TVtRTl2n7WUnE
	 Hrpb+nrdiatOSq487tOgwvmSowu2VeR2NjaFHPQrIF3oI/49ttXDHvY2FYN1Ep7dofg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efQCKRqb;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A8D606A6B2
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 13:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A8D606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efQCKRqb
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so530312f8f.2
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 05:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796995655; x=1797600455; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
        b=efQCKRqbHJl8SdWrZObgCPxQ5RpD787y1gSHN0zOG6Hfj469iZDDij8jmlvgLFCHYp
         QJWhj4wlDcYmhLM3/Lnm++Nyxr/4hk9pTqLtUm7WenqrqM9r6V9Iv4KevMb6UotBE+vQ
         5Nrr3DVVfBQFXmBznBYw/8FXYuuovgUr9fXE0e5KoLskvetGfU9GIHO9O+PYfmQyZszZ
         as/jhvTb3GeSQLtTK+uCNVS2yrCW8D9Cv8rDktYrcX/ZhbIJjXYiSj12cbl6G55xC4CQ
         7DEh1DGZU7uhUw29p6apHB9jdSIUi5AKDvWcdOco2hlImhRUXIF8iwdemMdvXy3wCHrB
         TTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995655; x=1797600455;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WIR5YBXbPqxsqPrjsl9owkYobPoqo08hzorquGfPgY=;
        b=h1muQqUwnEeDHV8lLsl+qdqrIwl6Pje4LivtsABfVRomXDJSCouFGIjTJJKVQVMK+4
         b2fnhE7Qz30yBG+tYcuiFp1zCZxwswzwUapTIzN9xiGk3kj6GNWWdiG7ZrQETQiq+6BR
         +2nPwm+YObRIAnJKWNsNqI8psc3jBr8AT+JLFFOF7IQnS+204qEnvOZ7QSQGyhWbe0fr
         D6SYC8y1YTgRdXfJfAdo0D6CTeUlccMgJqxjAPmFxnIKHWkgNjWbJe/VFPT6rNhlbUw1
         9yBYk70/yR5GTzYMTdqPeuT8UWQjEx0xAuVO8oYBNxzK78kmjma/u6mxrkVYzvdQ83m+
         jZgw==
X-Forwarded-Encrypted: i=1; AL+hErFfo6nQ/n+x30OeDj83GnMp3cWgDqi890dhk31tRqNxxGStauEoIbBwI2K01Oangu+fCctWxgvM1AzY/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKJf2BC0o4D2qBaZtdMJMcAJcvdw8I2IH9TjHZpewPLTZFFaoG
	gI+QXR6QRkZLcujXVSVyWgIph4EHF4D75UFflOMlJSdEj3aMXHrpQrg5bBlLNWDINS2EP+GaE9C
	5K+JGIm3G5UG8VwJJAA==
X-Received: from wrvb3.prod.google.com ([2002:a5d:5503:0:b0:4be:e4fb:cf53])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a5d:5958:0:b0:4e0:876e:fa18 with SMTP id ffacd0b85a97d-4e33f314ba3mr3249573f8f.19.1796995654561;
 Fri, 11 Dec 2026 05:27:34 -0800 (PST)
Date: Fri, 11 Dec 2026 13:27:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=AyID5rOi+9DvnCjT+kskW3htI4TIkmooZuVg9KsNw1M=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrG/pAnzJ1DtrovaUdTF7BNPBkwe+SV4hmjic2h
 nAvG8UraumJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxv6QAAKCRAEWL7uWMY5
 Rl4/EACgXb7xEL+dLYuBYPNitO+qPg/yzC9P8cp5ZbY5/AZQa0rGRA+iR3fcl/zDBGSwfc5vAI0
 xnrsBmXJocyfd6gKyuw9H+Uk2qjB+2ziJ+/7iX9IlZ6Fd3JjZHN+4vc8zeShkazZpfpJa04U9VR
 CuTTXFl+GuzeDCy/eNTxQ78y8ahMrr9Nns9/AqfwZqm4L/yRRKKg486bhi4T2M7CF55+MMtb5il
 +ehd6aoVuS2rsdOgk8ZSFzpssbrNZE7ib/BD+nxNdLtoekzRFsU/AvSc50esxM1E78ksl9tFSlM
 HUTwQMEjcZhYgly5rSeVIpw9lh1ZNkiumzNgAd35kbxDVEMWxic9YlaB17gUb7mrMenDqPx+5UE
 sNBpct8szKcnI0DxJygFIFKKgbMDMM2tfuFtQEbTQRHc6/3VwPsc1Rey9KXuVpz8IYZgSUrVz10
 m186f4PdqYquz5jfiHjwgArzBjH6qHu2flIKgq6kIiDJy/qJ9SkcObdWFNGC7uCAuoCYo5ZkL7a
 1bd43fTRlZ0OkpqDRO8evFsBWIFusvOHDA9C0mgs0/SFBa/3YfQmiKinLAnOeyF2OfzvXswcFzA
 WlVOtvd3uMZHc4ANu5JKL96nVSZprtPT6tbr8zpdT2CGqChkvh+w6ayHW76O11BKPPw67YuyF2s dgBAsbryq8ED+Fw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-rust-workqueue-v5-3-c9f03cb01d5b@google.com>
Subject: [PATCH v5 3/5] rust: workqueue: create workqueue subdirectory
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
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

The following patch will implement a workqueue builder in a separate
file. To prepare for that, create a rust/kernel/workqueue subdirectory
and move the existing file.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 MAINTAINERS                                    | 1 +
 rust/kernel/{workqueue.rs => workqueue/mod.rs} | 0
 2 files changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..13c0ef4301e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30271,6 +30271,7 @@ F:	Documentation/core-api/workqueue.rst
 F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
+F:	rust/kernel/workqueue/
 
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue/mod.rs
similarity index 100%
rename from rust/kernel/workqueue.rs
rename to rust/kernel/workqueue/mod.rs

-- 
2.56.1.987.g2ec0ab4260-goog

