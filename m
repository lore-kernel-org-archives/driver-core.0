Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259467;
	b=aYuUwUYZEsrXOHQRMjT7LSWn8jAGw6Mk7IRLa7hNGdQKdfbhZxihT4dyfitoRg0OsioB
	 s1nxQ+AkyGqsQTi9D4dUytWIKwsVZ3CEL7wuHwRruIm32k0GiHmxWIZLwvCfiOatlaZet
	 dZr44HYw+RNe/ZLnxvWu3xYryk7XLCeJnwSOAuPjIsoWf6TLJcTvqHBG0VYtCrqSIOD+r
	 BoF4QiPRiYH4OdEhVIjUN6j2avheprVOv6lkCTL7sFF2/YmsmKnshgqimUoUYHxrROs9T
	 dQ51ZqFHMIC9G8FQeVE2GaJeMBRg5IhXvmxT5P1yKr2GfvGO3TF4tY1jYwnFs4DNKcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0qr3Mo1yJfO99dnvSpyOGPrwt4tLZUvmZU5hF6uBUig=;
	b=DJUCWWpB79S2CmplijOZgJxIam7ohrV7ukO47gY7otoM0Ety4PdACYUKaEZt1In/vikS
	 PQdj2rD4wnnMTyd5GFqBTsnPi5HDA7xSKa4habzUFx8+Bec3+Nn9271vnFjenJCnTrKe4
	 tg9u/T0ooWhQey+P6MCZMOnEldV6S2n6km/UGVXzyK4GQojxDuBzewVrhJtsiE+VOCp3M
	 51hNraJ0/0d8mx/R9tKPFHZajOMqAB9EAGLPr3CmLL7yYbVXWRrmg1XRkQRRbcl5F7qhM
	 na0GZn9SNS7XShHcTmaGBv7A5i7+VkIKcBBfMuVM/WRa7OKbl1QISrXBBzH6NaQOM7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQEVroZj;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B37606A32C
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 00:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B37606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FQEVroZj
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso6826489a91.2
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 16:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259466; x=1796864266; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0qr3Mo1yJfO99dnvSpyOGPrwt4tLZUvmZU5hF6uBUig=;
        b=FQEVroZjuqrTdFAjUM479aPPiocIrkr3Tz85gVusqzKlZbBdlDcXbGnlusdMmfTx6W
         VllIgC+I/9x3wsP3P3hE6PPoS5oRUq43fOMqtXOFxD358AVdQJmZAr+toRLZPaq9d99d
         FqVAocby/JjYiJHxAfIDYHU/7HuBTGYy/Qk8OpQFg7GXUvxiOTW6oByZTZF8qnPEYy+6
         9U6cBi9M+3riZLFoCxnxRb50x0IIZ13/TVptXlUxultdGGBS2xQ6VEWjz3mu7CzSwkQi
         f5hd9IlytZkd104exNLT90s+5Q8dVP9GP1v7Yl9wdILlKhTibz0by+/omrC2PuCkHsJD
         /jPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259466; x=1796864266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qr3Mo1yJfO99dnvSpyOGPrwt4tLZUvmZU5hF6uBUig=;
        b=zOjtVwf6cRCw7WvFKFbYC66H0HJhvdxgFsPBWRDczBLPQvbDSQKEmMr1O9Oz066ltS
         r/qI65jn/A7at9f7L7GSe4y+IZ6tzjtwWo4tJsh7P6Vm/kq3DNPrJn25QJ4GDqFvvGdK
         /mzs8Z4Dh5Q+FkWKxLS/WkIViZmz0+/WTel+dkNQWDoU+JAcuZU8RhG7NzDUgDMzAtLa
         oVXIZX/YqHE1t7wtAhR1hHjrS/x18mirejuX2s2tqNaBILfETIX04UHbRm013uA2I2gk
         os9yBGLiJA+PAQEfSesPAkKj7JISAuVZ/NNOX8jE4+JSe18HllnNH6rRrs1IztQMG03J
         gpag==
X-Forwarded-Encrypted: i=1; AL+hErE/1HY7wjKVSP8ljQLBCdjj2HnPIhpNwMJM09WPr3Vxls+rK4e9g0XSjcKkentITd3i1ih5ZLiEeaSGLA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/oJ0H2E3f3Twl2PfmKNJjUQ5W8yNXp2GVoKFFwC9WM2RYjwHnz
	cFLQrd9rcaEKi4FOB8jZhPfxazO4fVUyFAh6zngvprPbiWrhOmMVhnfT
X-Gm-Gg: AZFdTZeVNFaIHBB+qqOlvHwUfFXfTx3x0aGjRecQDaXx/4DqIluKIYxHPROPKZYJC62
	9mmNqDbYlJtHA7mf1vTwYWYCAd1fg/jaBrmgBjPeZcOTPU39NmcpH+fHFiVIUjYojBMtXvtJgEp
	blnCXm3cTayLZzc0eMpCYm+z+I0feVS1PCfW21mwknoz9BWDQuvq8Bp4uQLyRDJWZJI95XEQd8m
	XfKc0rY1pF2ohnZ9YvdyLQI1Zmwsq6uD84wahB6mutY5D0IdAWn/EEtZBXN9+ujCoIdyrxc/2nD
	tDby1ic6XynqZAfoh+Tefh2FfxyfKcu/CtRSI2z1e4gZSTYn1Z5mbJ70l6VzUdc96lil3nmFbpL
	T+zOeeB3PzoFDO8JJkZ26fAGZnxfWQM91zY1a4lPhRtlHIVYLcSlOmz6qNzi98QI9GvEBMAS1pc
	hPpHTFDJHnF8RjiNbKG7RyMLWteMkUVNk+HgTEmgTqZz+ObaTZhIejQI+fprA+o3VoNkzihHvTQ
	9VNxm8vObfaeNEwNvtAFhf/963pEPDLHBkvnMHAOVWbBcbAf66SG8t6tD6NF6hT35RX+D0mGt3B
	FumSvgGJ7Zc6LOGGkqBt6pYc5bml+VITTx432smX/MZNDWM8guP5OdkibijpQE/P3m6FxQ==
X-Received: by 2002:a17:90b:5109:b0:3ac:97bc:4c98 with SMTP id 98e67ed59e1d1-3b41c9bc501mr40325554a91.64.1796259465998;
        Wed, 02 Dec 2026 16:57:45 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78561fesm1556196a91.8.2026.12.02.16.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:57:45 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH] devres: update node debug info on in-place devm_krealloc()
Date: Thu,  3 Dec 2026 08:57:04 +0800
Message-ID: <20261203005704.3066960-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When the new size still fits in the existing allocation,
devm_krealloc() returns the old pointer without touching the node's
debug info, so the node keeps the size of the original request.
devres_log() and the devres_log tracepoint then report a stale size
for the resource: a buffer grown in place from 1000 to 1500 bytes, or
shrunk to 600 bytes, is still reported as 1000 bytes.

Commit f813ec9e84b4 ("devres: fix missing node debug info in
devm_krealloc()") added the debug info for nodes newly allocated by
devm_krealloc(); do the same on the in-place path, so the recorded
size always matches the size the caller asked for.

Fixes: f82485722e5d ("devres: provide devm_krealloc()")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---

Notes (not for the changelog):

- Tool use: the problem was found, and this change and its test
  drafted, with the help of an AI coding assistant (Claude).

- Reproducer and test (UML, KUnit test written for this purpose and not
  part of this patch; base commit below):
    devm_kzalloc(dev, 1000) -> devm_krealloc(1500) in place
    -> devm_krealloc(600) in place -> devm_krealloc(3000) new node
  node size read back after each step:
    without this patch: 1000, 1000, 3000  (test fails)
    with this patch:    1500,  600, 3000  (test passes)
  Data in [0, 600) is preserved across the final copy in both cases.
  W=1 build of drivers/base/devres.o: no new warnings.
  Not tested on real hardware.

- Locking: the node's debug info is updated without taking
  dev->devres_lock and without find_dr(), matching how this path
  already trusts @ptr for the ksize() call above.  If preferred, the
  update can be done under devres_lock after find_dr(), like the
  new-node path does.

- Stable: before v7.1 the helper is still called set_node_dbginfo()
  (renamed by ba424bc2c7bb ("devres: rename and export
  set_node_dbginfo()")).  On 6.18.66 the change applies cleanly but
  needs that rename to build; with it, the same KUnit test gives node
  sizes 1000, 1000, 3000 without the change and 1500, 600, 3000 with
  it (UML).  Older trees not checked.  Happy to send the backport.

 drivers/base/devres.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/devres.c b/drivers/base/devres.c
index 9d9842fc5a19..d1baf7c44435 100644
--- a/drivers/base/devres.c
+++ b/drivers/base/devres.c
@@ -1010,10 +1010,14 @@ void *devm_krealloc(struct device *dev, void *ptr, size_t new_size, gfp_t gfp)
 
 	/*
 	 * If new size is smaller or equal to the actual number of bytes
-	 * allocated previously - just return the same pointer.
+	 * allocated previously - just update the node's debug info and
+	 * return the same pointer.
 	 */
-	if (total_new_size <= total_old_size)
+	if (total_new_size <= total_old_size) {
+		devres_set_node_dbginfo(&container_of(ptr, struct devres, data)->node,
+					"devm_krealloc_release", new_size);
 		return ptr;
+	}
 
 	/*
 	 * Otherwise: allocate new, larger chunk. We need to allocate before

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0

