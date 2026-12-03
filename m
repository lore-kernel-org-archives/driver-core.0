Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307172;
	b=qH7H3eGqXrWaIoHLuF6HCKkBUz5S89H9lnL9RIQLXkCcXeGun+Eks6I8jnc2emkz+0Xd
	 Icnr48mGcpvU3WPlvxCebwzGXn4ZawMculy1ABub3iWExOIEjCNDI8h1yo+jFAW2e9CHJ
	 0U60ZV50FgF2suBUP0T2R4VWIgqo4K3KNhe66zuONNowVGz91RcTDIx3n/vsV77TGp86+
	 YPWO8oUHwVsGZYoufJOIqmZnX34alZ4Lqr+zOfjTbhdlqGVWcSdfgaVNDvMpV3Uyvba7r
	 sPZYWEedJNVZwHk4/0J99WBgfHqV+Lt19d/AGIZPL7x5Onhg+OaENa1PhxfL+/RR47A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3G9codtXeqHukxKC4cUrIITAZame9LG+zKAAVEiicFQ=;
	b=wtq9BvuflGF8S4J+vSlXcnv5ZF+ffDAl/oqYCpk7MP5kduB9QgnEe7XbQAIK9QMS0U2H
	 vsMR4f35PN+kjORTk7Ixv2Di4S8k53R5l3RfC15CEORFnzuuR93BdmfSx09Lx6FC7aRXQ
	 NggtO0E/k7Hn7kUOjHk0OCqgiRwRjLP4hu61LtCzcBsDKSPkB2Z8qyP2NHOCQ6WKIp9rr
	 ymmhnO7PIrIkQupZZ4xISs4wE6ZZirlOfC5ajayKCKJ0F/fUgxfN4alHgi9Pc7UJ41alY
	 XTCvey9EqjOYqhBa/LLp7hLEqUitHAZdHyqZlqeXqrtIRCYlHjj3hdefEPsDV535bWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUFaFQfx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9398D606A322
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 14:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUFaFQfx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796307171;
	b=yNQOSiXijjyw96MV86Y0a1kQdZH5XTUcv53zMr35lYzm/1JOH8gqb8PjOL8cvZ5CttG2
	 vWZxWNd526N5CnqN4djDm7Y6iUm9ZNZ1C9v9rmbxvu06zBjaxobUVqTEX9O+7aXoMehyu
	 /i9xbjQK+wDjsC+FSZffLB7jNqentblZYP3TJ9yvyzKo41313OW59pQ6j69L9Lnmg/zvK
	 v68LVX+Xfs+FPqNMCPO4UAl4TtbUpkWbbg7aktF1NarRYBFmJNrS5xnn1uxP9nELi7vWs
	 JkZfwx87GwMjyZV6Q05S1iIXO7M0YUHTz8AEbk+CFUiOkuadwgzkkn5LpXhJVs8kqzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796307171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3G9codtXeqHukxKC4cUrIITAZame9LG+zKAAVEiicFQ=;
	b=UZLlJXYEtosMLRUQSYLEbDrrgjSd2tsnKw7MKvq05QMMjYB1e/HiBvuvWpd2TP9nk4YG
	 LMepCNm30U0RqV/nIxPRaqmkBUVGSW8fFem58+koy6VNS8xUaPQc6mfVFkqyBkUP5rQD7
	 poKIwGoJ3PHha3BoW3KtFQIxxwgLPS3cqAMd1mZBhn8ljvT5QRZU1sVl21DtIju5v8SN8
	 eJFBIjWBPdowQCOdHRYKv8CYLuq5Cc1TtE56PVkZy0KDe4OgiLFxSALpbYmdxiOMJplil
	 NyJiOcJBoauaAITBlIbNa4mQpSHR7WNni2anPR2s0YWTkWd1DE0VGeTtNqIF1IgCC4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE02A1F000C1;
	Thu,  3 Dec 2026 14:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307171;
	bh=3G9codtXeqHukxKC4cUrIITAZame9LG+zKAAVEiicFQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aUFaFQfxbv69sQ0v3FJXb0yb+8kMSk8iYNVOJSgOzz5pUa1Mltd9+pkuD9/VggrMl
	 oWGSz1AW9QCp0rtR1cjUnQO6LDVywIV1LsbIZNAbiWzVg5CDqHqyJSvznUoRNd8MW/
	 0WZcMp6CN96DSDp3RpOpwd0slMfAQ8m4UuLCmIcV+PmvozH962e+Hz7PNdHtlU0wTw
	 il+EkRLsoZxzEnP/kdGVL8hvGIYAAy6uY/Rd+9I7GO/UU+xhKItBMpVC4z4cJ179jd
	 434ewsLAgfHFO3Rd0ELz1MycJnKb4zMYqwQ/m80UWqYZbQgNVqfYKNzCJfkJisXCXo
	 bOzuk5P+iTy9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4182C4F9BB;
	Thu,  3 Dec 2026 14:12:40 +0000 (UTC)
From: Yashvardhan Saraf via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 19:42:39 +0530
Subject: [PATCH v2] devres: fix kernel-doc of the variadic
 devm_kmalloc_obj*() macros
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
Message-Id: <20261203-fix-h3-devres-kmalloc-obj-doc-v2-1-af447f976374@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/42OQQ6CMBBFr0K6dgxTRNCV9zAsWjqVIlDTlkZDu
 LsFL+Dq5yV/3vyFeXKGPLtmC3MUjTd2SsAPGWs7MT0IjErMeM7PyPMCtHlDV4Ci6MjDcxTDYFu
 wsgeVUvJK67KWssYTS46Xo3Sw++/Nj/0se2rDJt0anfHBus8+IOLW+/dXRECoxIWKEmtEpW9hD
 uJoLGvWdf0CmhLuSNoAAAA=
X-Change-ID: 20261203-fix-h3-devres-kmalloc-obj-doc-b27ff58bb814
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>
Cc: Randy Dunlap <rdunlap@infradead.org>, driver-core@lists.linux.dev, 
 Yashvardhan Saraf <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796307159; l=3641;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=HE24l4vmvGxRXk0wBZolHDVA6R3/Os4UVurYwzVmpvs=;
 b=8yLlQaW/hMeBqhhA2XkejOvvd09KDAkkUzLYPDiTO21iHKll7WNozDhfrdEFAOc9hlfDxiNc2
 o3FCmE+BUuADAwrblVI8v7nr9CYKEnuvpTfz2QjLT8zi3q4zYb12ThT
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: Yashvardhan Saraf <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: Yashvardhan Saraf <bobmcd@tuta.io>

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
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Yashvardhan Saraf <bobmcd@tuta.io>
---
Changes in v2:
- Use my full name in the Signed-off-by line (Randy).
- Add Randy's Acked-by and Tested-by. No code change.
- Link to v1: https://patch.msgid.link/20261203-fix-h3-devres-kmalloc-obj-doc-v1-1-7a9e351811df@tuta.io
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
Yashvardhan Saraf <bobmcd@tuta.io>


