Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241337;
	b=Ma5JMVxUDEiEEa8lt/j4Oh3Y1Z7xLuchYQeIIcL4v7P4V+zX2vj4pIO0KocSi0hwpIf3
	 1mwz9cCO3dKSjm4BtF3SB35GP/oTAgMYcTAZmV8PevXRG2wwR2cMP2dTympT7tKWhmvWs
	 N1+9oeAteysXSfED0VwBsWXzQwR5Gizq2E0dxeaFosap2GCGJ/waoryJ35Z4bi837y4XJ
	 wgTvPGhYIJtOCjyPSqATFeGmCm+KZcxemxjYYzfuuHWEfWgLtdhaZxPn53Zk87Dknc4FM
	 bRiWF/G8V8lY/Bv3DWAH6flmMxXAAMdJ2SnbZqApIDoHhBIjPEOVM8+73mYFN663ESw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241337;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mku9CSZNgM+2S/vBgelJtkFngGk4amZvKKS2w9wAn20=;
	b=Be7vLuvTw+VMJsKizJxAFdJZ4iDWRrWNBxZErBPykyGhNlHAm8j0s39RREUxcBElHcvu
	 izNeW9V5xcDQjo3bUjNR5FP9Vi7NkxswbH31uKVoacuRqvep7nPTscwN0/JAo6tnaZt90
	 1W2BQEEd2hjjx9woqC0ja3l9eMSgfx8o/B5lpmwQ6v0oDkoqQ6CS6FPGQFmnH4QE+bVjD
	 FtuGvAfmfcMYmRRNZs/OngxOWuRqS+9hYg9bIC5CBDINVPRvTc67qyrc/QqKsXmWphJeZ
	 G337xfZ2joRDA0uzQmU2hwVh4+JXRKCwavnpNUnmNFSv+FKW0QGCqX69G+h3Zvs0OiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6J+HISd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22802606A33A
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 19:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6J+HISd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796241336;
	b=FlRCi4RzAJArhrhsYiV77AHttLAkkTvdQ/FsN0mZbJcRB3AicFyKsDgg3/xeffAtdz9a
	 /R4np5vkXC3vSifscqo1gF8w2Ry12oAY1cr6FVibUT5jjK625eZvL79j9u4hlkzBJT+2R
	 suybnEKUv/FsptdGSAlnzUdcDZywJkKcPL/gI7C4EaMj6GfqGMSyzJIIo0MqI0qJK3VAf
	 y0srenfTx6eecraQ7MdSv/xXxeyLNuh5HoRUqQj1YUfpKewCiLCx8WLD8iHF6+mYQ94Ud
	 YerC1bf3F2AJ2nuSkcylq6v9KzK0Hjr/+3xg8hwig+3IRTDvGuKWfU88reiV2JYI1kQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mku9CSZNgM+2S/vBgelJtkFngGk4amZvKKS2w9wAn20=;
	b=lEcDFGyknxjtS/5DTUMmKWM+zzEr5mGsmG1gkX/x9OZKcKGyVWD7fdfqvE3g8tq3ny2r
	 J8Ia/D+JlcOzedDf+UgOWfhUgfaTB3spKWpxKAxwBhzQhLKdc61ZYMUQVY1Kj5xDaKkVh
	 kzcAsP1QM4NKkkKxgJWR5vyEg5zgH1zYR6FUE0QRKhhXk3qD3D0zHbN1UDylSO6oMrcfz
	 IOjS+M4rFR+/ORluhnqR9Ao94THN048dSpgIS/2+efV87PyzbbKKgbL+YWZlBs5ETaRZi
	 rznEds8e8LcO4U4AKUS+O/txE3xGDNppxFk14mWPHRP0/9SazMb/gxfyHws4j5mlEow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 827D21F00897;
	Wed,  2 Dec 2026 19:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241336;
	bh=mku9CSZNgM+2S/vBgelJtkFngGk4amZvKKS2w9wAn20=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K6J+HISd+TsuxKvAbb57tgPo8Sprd8DGG2cx3ABkN6tRRVaGGF+SZqnGADxUAgl7y
	 97uGkIP8oSo6l4evxwhUzlFKdJVLpXazwhVtKZ3uU6Bfp8Q5RX7TAa3YBPs54YTpla
	 b5haQ+xI6cFQFP1PQXoYbedsYplIH+ls4QVrXYC5+4yqDzDTIQhf62ySn+FzywMQyx
	 qtSo1h/hFSMZNvu9HDCFYrIa7pTrl9OxtTrVTJVxMMhczmc6B0VqMNOffx6NpKlwrc
	 7J+lrbA58sabjpVj34HUc55u6RHjlrQrnABjYhxF2bSFjM97T3UDjgRD1JyaKhPyV8
	 3siE3Ra7QtWxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F41D4F61B;
	Wed,  2 Dec 2026 19:55:26 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:21:55 +0530
Subject: [PATCH] devres: fix kernel-doc of the variadic devm_kmalloc_obj*()
 macros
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
Message-Id: <20261203-fix-h3-devres-kmalloc-obj-doc-v1-1-7a9e351811df@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMyw6CQAyF4VchXduEGbwQX8W4oDMdKSJDpkpMC
 O9u1dXJtzj/CspFWOFcrVB4EZU8GdyugtB3041Rohl87Y/O1w0meWPfYOSlsOL90Y1jDphpwGh
 L/pTSoSVq3R6sMRe2w69/uf6tLxo4PL9R2LYPcrNgk4EAAAA=
X-Change-ID: 20261203-fix-h3-devres-kmalloc-obj-doc-b27ff58bb814
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>
Cc: driver-core@lists.linux.dev, bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241325; l=3352;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=z629i0YfsU6cSa16yzlajgaeVym5IL8v2AqtVlIIeeU=;
 b=DRZalzI53zi/6baOsETqI+PJgjMsIOjkTHeuTvjLykhfbytNq+ulUhrmQr/BBs1w6IarddLJE
 9ot7ltc04DVDJTaBmcbt7N4Da9bqq+rnr/LdVmir7LljrwqZ/VKFswV
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: bob <bobmcd@tuta.io>

devm_kmalloc_obj(), devm_kmalloc_objs() and devm_kmalloc_flex() take
their optional GFP flags through a variadic "..." parameter, but their
kernel-doc comments document it as "@GFP". scripts/kernel-doc therefore
warns:

  Excess function parameter 'GFP' description in 'devm_kmalloc_obj'
  Excess function parameter 'GFP' description in 'devm_kmalloc_objs'
  Excess function parameter 'GFP' description in 'devm_kmalloc_flex'

and the optional argument is missing from the generated documentation.
Use "@...:" as include/linux/slab.h already does for kmalloc_obj() and
friends.

Documentation only, no functional change.

This issue was found with scripts/kernel-doc by an AI coding assistant
(Claude Opus 5.5), which also drafted this patch. It has been checked
with scripts/kernel-doc -none -Wall (the three warnings are gone), and
drivers/base/devres.o, which includes the header, was compile-tested
with W=1 and smatch on x86_64 allmodconfig without new warnings. Not
runtime-tested (documentation-only change).

Fixes: 29a86e8818a8 ("devres: Provide kmalloc_obj*-style API for devm_kmalloc")
Signed-off-by: bob <bobmcd@tuta.io>
---
devres: fix kernel-doc of the variadic devm_kmalloc_obj*() macros
---
 include/linux/device/devres.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/device/devres.h b/include/linux/device/devres.h
index 7656c9ecd4da..a17077e07590 100644
--- a/include/linux/device/devres.h
+++ b/include/linux/device/devres.h
@@ -87,7 +87,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
  * devm_kmalloc_obj - Device-managed allocation of a single typed object
  * @DEV: Device to scope the allocation lifetime to.
  * @VAR_OR_TYPE: Variable or type to allocate.
- * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
+ * @...: Optional GFP flags (defaults to %GFP_KERNEL).
  *
  * Device-managed counterpart of kmalloc_obj(): the allocation is sized from
  * @VAR_OR_TYPE and returned as a pointer to that type, not void *.
@@ -104,7 +104,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
  * @DEV: Device to scope the allocation lifetime to.
  * @VAR_OR_TYPE: Variable or type to allocate an array of.
  * @COUNT: How many elements in the array.
- * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
+ * @...: Optional GFP flags (defaults to %GFP_KERNEL).
  *
  * Returns: newly allocated pointer to an array of @VAR_OR_TYPE on success, or
  * NULL on failure (including when the total size overflows).
@@ -144,7 +144,7 @@ static inline void *devm_kcalloc(struct device *dev, size_t n, size_t size, gfp_
  * @VAR_OR_TYPE: Variable or type to allocate (with its flexible array).
  * @FAM: The name of the flexible array member of the structure.
  * @COUNT: How many flexible array member elements to allocate.
- * @GFP: Optional GFP flags (defaults to %GFP_KERNEL).
+ * @...: Optional GFP flags (defaults to %GFP_KERNEL).
  *
  * Returns: newly allocated pointer to @VAR_OR_TYPE on success, or NULL on
  * failure. If @FAM has been annotated with __counted_by(), its counter is set

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-h3-devres-kmalloc-obj-doc-b27ff58bb814

Best regards,
--  
bob <bobmcd@tuta.io>


