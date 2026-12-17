Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493952;
	b=JVBpsEgw/cqruLkbS+0cX0xgAc7AIRFhJErpYBZFS+h5Zg40eoHe6XwfdVxDXNw3tJ8R
	 hc5lTsYqRbYVyYyoz7vRrI8BvFZhcIEYubzVNLNDjn9mk3ecpSnVlCIwn+QCWJ3RcYs7s
	 chjU6LONlWeNl70NKOw58O2FyyJ6pph20Wr/EM7qHi3sFONQkcY0ymRNGWk9W6DcTw3bl
	 zqcbKctljPiDtCzKOxOCnx6Z3hen6D4cLSn9uYrhoMmiuqbjKtn4UCFwQsidZNU9j801z
	 iNq1GXOfBXKNXlNV6EG4RkowZU/K0Nq8pBXv21jnFFh44LgGGYuk1num+ZNUBxgTLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
	b=tA/gNwXfOEViJsL29E+kjXjz3tWVTYl8uXiUlhPLAW99DFZGrLh0G5enLEXwJHlsmS2+
	 AhHFai7Bz+wuByGCIgxXM1Ts6Vn8ABBENETZjJvoUIv4koRxN+r94Ua3q6IiZR7v7XXix
	 cU3VTaqEu+/4mBEZCuKlD5E/lLuZpfrjSokQEgB/tkB5CfYyTeyXru5TK+tCjP59sx7tp
	 7N3y8/L9Vygju7juZjqFbm6wYRpav70bNuCdwJ0YkKEoFMSmRtNV4a8YoTqP6XEylfWEv
	 jwLvg8u+fCY3RNCX+MxCy5l7bbJBdtdijtdfzn97I0TxzFB2qk3f1fL7pOYCPlhY30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlTeEOKl;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A35606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlTeEOKl
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so302569b3a.3
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493952; x=1798098752; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=xlTeEOKlxGw+xVLLlUiNu8RdKkUHx+mXas51cih26VrIkCNnDC9Cd7I1oFhegtIztO
         bv2fjZpGgB8boxtfJSSAT4T2bvlNkTNPAd0v9flXgXUtpA+uRLqPXFVDtlhOVBbRWHUc
         zXEbErjNRaQzEpCW2+b1IA5pER5sS6mVvr0bCvPgRcvk2Ftp4nAmcQC/7vQ4hmbozjKu
         fmQl9JcixZ/US4/WLq8nSvcqXIuLnx73iIEIPQoTNQmcuW6ZuV+G150EgNbITXGcTxRW
         TQ6GtFyp2jRFLbGhmQ+cA/2iDkRiAwik+Fi73PAm5Ln66hilovR+N7z0ZDx5+Vv9pOCP
         UN4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493952; x=1798098752;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=GX1XDilz3yJtQOikanuH9iGUCZqzO1fdY7sY8je/HcalHDXKIeQmXDo/5FE4p3rYeE
         G8QtZQqf1KQGCxv/cV2Kj5IR3dJ9zwsQdhytrEiEOGJ+lHGTBtXRAdRTgYZbDYmac1rv
         8o61STol6q921TajaL2iw62tw/Pg7WRX31FoQH7zd83BP8m6sKlQbsE6Mj/QHxfcbD3m
         29y6YseEyIqpRuWp6MA0ZPLVbu3bM+YCh0ge/5sU0E0Y4z0J1lgDrDwDK6pv4dH5IcnU
         CufxWSMNf52vlYqASc14eiUFZGeK7vCpJNwWFp/AgK+4kRvLpYFj5T8q1SVvOULUTHte
         wVXA==
X-Forwarded-Encrypted: i=1; AL+hErHSVm+nBY5JFmCp1HEWcINB+ZKRo+j4EhVs3mzSwp/j8fBVlo01v4TV/w2fgackf9UvAkyDo5+sBg5HFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHX+0/yYh8S8P6OWBLiIFrOehel9V3iXfac0ApOVqyGSsxgZNwo
	Mo8cd8gP2u6lqnVHMamt3uomHdyWjMoE7/PzP3AM2gaHge9YeoQ2LFnQ
X-Gm-Gg: AZFdTZeSZyzBkjXIjOJZSXwiyxXLp2DcjyqPbiQO0D/jYIvO4lugN+w0J4EFSpFeJjE
	YM9SOOe8732rI9klEg2fcZcbOOPBDq1ln5oY1/UjbY+M0Z1m3OBR9W1aAyEb9oDjzxsfqcC9r2E
	/dRBy0Utwe2E6gjvWHdEmLEYYAwMwfMR4zUp2gtQtV4DnP6foUbC8xPWmzOuMOystJvB9KXhYsH
	SJ0iMqBTfYansCt4+t9Be8VF8d8XJ8YJlUVT/Hr573UxEZFA2UrzJwianL6rKQR+YOmwb4cdEdG
	vgIVeywSe9xFFbZ85roJuQvpot3Mo1m8BMV0X/jWXARSAvvLYS2kPVo1/lWPrC0eYf+wyGE0HA9
	NFNkUSx8QpCxR5tYWPWuz74ubWzZFQpYS9bJB/p70sy0e+VT3aYUrJx/olfHWDfj2CV6o8aNzGk
	RpJk3zDmQ2RUdQzGuAzvlaWl7NkWPNdUmLv/XrwATFKXQwUyKejNrR2t/HaspnLQJBlA+I2ii7I
	mpl3aNJx706+vf8sGh6kIXnEtED+SCEHFcgMLfDBlDG/sCq2Q7QJCFl6kCo/oWF+XBs9l2ka8k9
	nYb/UmbRPg6fyyeRjNmpJa98v4lnYvSPkW8oj5gaqnemQBImh/gP8XBwj7hKCvBu41DtGYVzLsN
	3kiAjCMRtOEJ5TcnoeisrH3DITOQax29+LTStOqFq6Q/cOYQ=
X-Received: by 2002:a05:6a00:1798:b0:8ef:5962:8c4d with SMTP id d2e1a72fcca58-8f211bdfb0amr774231b3a.38.1797493951733;
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/tyr: synchronize firmware sections for device after loading
Date: Thu, 17 Dec 2026 15:51:29 +0800
Message-ID: <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API added
by patch 2 of this series.

 drivers/gpu/drm/tyr/fw.rs | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..59d94c70522d 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -19,6 +19,7 @@
         Bound,
         Device, //
     },
+    dma::DataDirection,
     drm::{
         gem::BaseObject, //
     },
@@ -166,7 +167,7 @@ fn drop(&mut self) {
 }
 
 impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+    fn init_section_mem(dev: &Device<Bound>, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) ->
             return Err(EINVAL);
         }
 
+        let sgt = mem.bo().sg_table(dev)?;
+
+        // SAFETY: This is a newly allocated, native shmem BO. `sg_table()` checks that
+        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping live. The MCU has
+        // not been started, and no other CPU user has access to this firmware BO.
+        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
+
         for (i, &byte) in data.iter().enumerate() {
             vmap.try_write8(byte, i)?;
         }
 
+        // SAFETY: The mapping, device and direction are unchanged. All CPU writes
+        // above have finished, and the MCU is only started after all sections have
+        // been loaded. The CPU does not access this BO again before it is unmapped.
+        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) };
+
         Ok(())
     }
 

-- 
2.43.0

