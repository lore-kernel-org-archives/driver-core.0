Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709336;
	b=RphcJs9PEQxjZh7YvLJZL2LuPWeTXku3AYYcDXL/yVhNEMlsaYULKHEuaJA8Yuz1qanp
	 IjoCZv0/N7C9A+38DJ/1C/WOGv0XQRPayZgrCnDIweKOvYhNSYPe4aIDa4nLPPZBODNAJ
	 fhNs7h2uUnVILXWnD691u60lKi0vzh5ysAeExDACzioatpNGpOXZ+j7P+hvdzmGv65Zyu
	 dtCQR9llf3npkLQDr8W5XzT2pZNOaWBjUKSaqgsDsMp1lTDNcK5CqJIU92W4S3CHa7ttv
	 E297934BJwwfAFEKNFgxXkRP51vQWd2LBrC5xNRFocxwf3EqmTirWUOWQtRddcPf2xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
	b=K3q/hYe4ReAfSydRq6N3sMblx1q88vvu5wudvteobSal5AcDRR6AcqQS/chfmFUK2wRO
	 HsyQ0IwKK84LTrY3cbLxzHHcKtx7jL/Bwq4hB4Esn+9t13I30q8eYOw/uc0uaBGvFZ1Vo
	 UvfcUclYAWs+dvlHrYzc2IPRQfK2cyPAX2bs7lBdp3eyJnklrwK4bgOM9QMFeSVTEvR36
	 kDbW5FaRsR4H2EuNcen4NdmbCQLxDQLE5C/mYjdp1w8ZR3aSSKBbQ7VMRfOmFXoPtSj+5
	 cVzCDv9k9ZhlS27kXEdTDytIr/0ju7fk9wktrnf3QevljhRz1+ABDxlKRYtYx5cZ67w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im+rNinR;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC6606A332
	for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 19:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im+rNinR
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c91e29ebaso411590185a.0
        for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 11:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709335; x=1798314135; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=Im+rNinRl5gfsRnNyFGKz4CVww3MBqiwVCq4V6rKz1GNOYsls1uX7NfKY3FD83vRor
         IvMcoThUtsx3oBM2YYsMT30VbUeREVWyHlHQcgAt2cMAKx0nESTqYt66W1scexZ8FnzF
         5cpfa2gVqSgYNMdAASUSPEnXNvXQtDrnxVWW83P3PQB+evHFNcHK6BEeHGATS/xjjHSk
         HFr9QPwq1y0p33E4Wz3LsTrhTijliiRcitbdvr9YPDpTxADC29Tdr4tukWcocj8u7Hbq
         JevAGHRYsz/Y1q0oxIXUw25qDTqFp7qC5WVDtq2sz4rBAoiJIiAitHmgSWMIa917ld1Z
         9nAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709335; x=1798314135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FKCu+JjTjvZFcKGZizVRUwNa7DuL2zCvnRaamupR2I=;
        b=kG4nOHayCKdpOOqGi0NXTF2ym0+ODMy6S0uowl4jNfZf1uE30bq9b5FwH5Z/aj0Ap9
         JllT5yI+Pfb3u1kfR0Adbg8ee9IRT8kKnXWqFKU8MqUc2AQanqfwK9cGRRmtezqckTEO
         ynX/2h0cY0CKTpR4vta2h9/oHvIuRdz9OkSrHUHZnbF+qjiWSMZZdXR29Imn/n6Dw8nP
         d39nyIvmWr3owZkhC78H8ZJydWFOx/tTGmuPNJ0zOaFydl/DXZ+zCYQ25QUQpC7hMHh3
         Y5BY5Nf3AyBkOUandXJrOEt4AZl2E0tPQtYfox7Ltb6TlEax9ya9vDzCc+T1IhgAD8Vj
         /+EQ==
X-Forwarded-Encrypted: i=1; AL+hErECwXNuxmfrWSzvxgS0YtM8raZOeYo/uJedIhQEBqKdPKqmu50LgD0qakFArhjB6hNbSVE1BicFH+qNXg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAy5EO3vQ+pYIErjGVnK/Foozf4qqilEmJCS3/mJotTapUmnsa
	q9AlHMJfZ5WU5zbwBY90k7U0iXuzPC/qUHPKyDuDriBb0axqeGsA4RlBEx+ayBM8dE441g==
X-Gm-Gg: AZFdTZfStrAyZ8q/elttiNTe7O5VggWNZ2MQKKilaz+8Di1CwtrvbwzN9Kqmr6s347a
	RKJ678Bbugm134RHQc0TCDXUQNNdKNAlKp7cfIwwLaYNxYHDUexhVdWwMkI3d47n/EZfTxo5tV/
	RPhNd/tj1pDWJpmE42QtLcoSCfcuU/YqYNOefCKR1/2Uj93PxnHEtUuHa6nuWt8qNi/T5ucvfma
	HpduqZwiZx3KfyEUTZw5yqPobxReTx9HQtpBSwtXazzDKSo7VjGgZfGZUsSHhTOoU8ti7V6TgoI
	xdWHozJ4We402L92IclCb5sBGKZuWgtQ9lb7Ood9XFQqyC1lI7bB9igK1jwgq/ayWYX8xLqZTcd
	4+vvoiMh0vOE6+7UxcNcmcAeTQyqYWtJaiFbCCnbuY9LGpaEqhaGrOtrTw8Y/s7KkeF2PsIszgy
	RjfFKCzNJqEpCeCbOpOgv7TvbcihcXbqdCJLNQDrdtWA6MWIMvUlmrjbE/ZMxYqcjP+QPRtcvCl
	riWuYE3jMSxi56yNIoxTLVvBRU+6VLuyzZnFknkMhnbigoN4xd8DFMKk5ehkHUDhwS7q1O0y7zI
	VemDCWFtpORM3lUTEnbqRke8eBElW8T1BgxdB8SdsoQZq+XiCEtxEpPxZybkE76nvLd9GUVdjg6
	I8nzsMzi6J8S/wo2k
X-Received: by 2002:a05:620a:4546:b0:94c:9c7b:901 with SMTP id af79cd13be357-9520ba1db32mr388826585a.55.1797709334827;
        Sat, 19 Dec 2026 11:42:14 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm6611446d6.28.2026.12.19.11.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:42:13 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: [PATCH] rust: scatterlist: reject DataDirection::None
Date: Sat, 19 Dec 2026 14:41:37 -0500
Message-ID: <20261219194138.1281692-1-georgeandrout13@gmail.com>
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

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping. Passing DataDirection::None to
SGTable::new() triggers a BUG_ON() in __dma_map_sg_attrs().

Reject DataDirection::None with EINVAL before calling
dma_map_sgtable().

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/scatterlist.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..8d670952ebf0 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -204,6 +204,11 @@ unsafe fn new(
         dev: &Device<Bound>,
         dir: dma::DataDirection,
     ) -> Result<Self> {
+        // DMA_NONE is intended for debugging purposes only.
+        if dir == dma::DataDirection::None {
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - `dev.as_raw()` is a valid pointer to a `struct device`, which is guaranteed to be
         //   bound to a driver for the duration of this call.
@@ -412,6 +417,10 @@ impl<P> SGTable<Owned<P>>
     /// * `dir`: The [`dma::DataDirection`] of the DMA transfer.
     /// * `flags`: Allocation flags for internal allocations (e.g., [`GFP_KERNEL`]).
     ///
+    /// # Errors
+    ///
+    /// `EINVAL` if `dir` is [`dma::DataDirection::None`].
+    ///
     /// # Examples
     ///
     /// ```
-- 
2.47.3

