Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948651;
	b=JiZNvXXH0Qd2kdauOzK0C00kKYQraAOfAspiTmV/uLLAlPsuuviDwPlrk42j+kPIrRJn
	 /Z0lXEsfiZx+GSzoQfE0nGNudIAjxVeAa7AX8my3MBKrj/MtGtKV00tjXcii+Y77IdgUm
	 BDNJCUn9fK1HzwTQQML9hUBOydRAa/brUNdJRED6M7uZLWiFIgXjPMPKz4MWE7xWxaW+T
	 LimeWLnMpjOE6WIyBwrlGBMpunMUi72WCaA3W8lvXnWqoEUJt3oc0vDGmQyhe+7zmeBmd
	 R3B0HcmrU4dnFbFjfajWFuWdU5uZZvxnCok0r41Rg+hlzefYUzJOl5xHv+Txb7a3spQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KyvhlKk22YjuDLV3o13cS2LOdEGjV3ot34ovdeBrTl8=;
	b=CZU7p4JvFfZKoNfI51DXHNxqbCEUtue+UYOTS6AItr+GzzFb78K+doi2dQvwiEmFPBWV
	 pYlF4fcKmJF92iBbKsd/ND3gwPqTUTnrsIYRCAHffapWpzY6VHlY4oeQ0s2z8dPZ/ZFoA
	 u0JJf+PdQQ4sBPLHu+NQvy/MhT3RCxcNWdOe4dYfIHTcFexCWY+m8uKKXKsvWKMid5DsX
	 v0IywuFlRvCKwzNnmyDiaUJRtDfhRY1oclfDqrdnIjS8VWswbQHLejyq3XQcJGbD4QPMK
	 LMoAoODRsunz+OSnXc2CBHviAoQtdzx/KpPoXvrEELVS6+GLBCUxicZw/uDIFhotDsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Oa+fDO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC3606A333;
	Tue, 22 Dec 2026 14:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4Oa+fDO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797948651;
	b=Q4SiVCCZNlhTiIANAC/Daz0CSCdTFY4caaC8OvgwPG8OP4wNJZzqzDFhOYY2p3l3OrX0
	 sjRNKRE9zD39ydJQjsc8QEVJuxGv2oJMoVqaFLUX6rgiOPHgfn32nqDGu50009Nx5g7Ll
	 hJlF17YfWH11Kab2xWGzA3982LpVT760TTV2neWPUqrsHyRQe9NYOimd/xhOGgQfbW56M
	 cDfTU4pMP5yZZHsVKTanVyGIG/J9EKIMPyM5GiiFQGGV0FTkxDNyjAF3SpjBeqaOBsmo6
	 wcLd4MAcZrqT0KMoov074eHMSRKQH/dGqUv69zXoA/nmYuKG7HPiY6dUJlfVLjPt8fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948651;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KyvhlKk22YjuDLV3o13cS2LOdEGjV3ot34ovdeBrTl8=;
	b=uGXujhkoOgxPxdEfdnZSfwCW2DLwNiqPZwvVgNWjRC8JauQW8ZkQw1mE+3i3TxJ4RN5w
	 ljgzuuwn1PT7XFrZMgURgQtWc0hlbFe3TcvuyMv/eypzTvPA6GUY/kbBkpBxwrMU3ILd8
	 551iBX/mJuNAqByoUYAZoDI8ZhYl119SJ+8PcLELYZ2AMYUH4qMT2wSOO7l2LyMT6+RtF
	 lwQOIwK//KF+GVpfhUvVQod1Z9tcFZS0uENwl0Ze1BXNsSlhYbsbQNJKPWb8H/1H4uoMP
	 Ebsx2pqWNeBNTevZRVa0X93egpBUioedkOBBDv2ig/NVKbhoQnC9gnJW03ewoY3mecQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4B861F000DC;
	Tue, 22 Dec 2026 14:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948651;
	bh=KyvhlKk22YjuDLV3o13cS2LOdEGjV3ot34ovdeBrTl8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L4Oa+fDOXhCZAq+qSZKglfCAD47yY3ZTktIDLcYIV+YPWI3fKV6Nbh5yvb9jlaq7n
	 FtcHlExJ2RXlfsDENwNI8uxziMkONc/7JUYEiYMSmq6v7VIrsVB1GUmzIOL7IgrvbY
	 4n6mm4YnZXGddFhPZo70ZpFD2GrIrhdUhqi0Gc0MgIAJWKBFOH49+AOuWaGi8U2DYR
	 +FPHP1lctbwkgdJBZaM4+4Imr7/9Gi02ItMem4IfnCohs8pm3FOGReYPBVZCp1jFga
	 1rbv5Sl/AcIummdBFuxHi9BzOkXrFJw9wdWRgLJM4z7gMnOPo5oXvJtwAGHcHNYZqk
	 r2p6mopSZuAPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31F8C56836;
	Tue, 22 Dec 2026 14:10:50 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Tue, 22 Dec 2026 16:10:42 +0200
Subject: [PATCH 2/3] regmap: Drop failed raw writes from the cache on all
 error paths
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
Message-Id: <20261222-regmap-drop-failed-write-v1-2-7a0782c6d469@ahmedabdelfattah.dev>
References: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
In-Reply-To: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797948649; l=2753;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=2KEUvrt2xsSPsdViQcGLtLyIt0PlOBMuBZZ8u2DsMx4=;
 b=0bdhOYn333EMgkll0FlWUimPlXggzH5CiDOqxNxoQhmO+oc/npMwvfejxTPQA51qSjTuRpvYb
 A5V/ktzaTrHAS/lDJ3tDnjD3uK6YVdiBvynmLGic0z0emd4WDIUsqUQ
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

The cache is only corrected if the first attempt to write to the device
fails. It keeps the new values, which the device never got, if

- the bus does not support gather writes and the write of the linearised
  buffer fails. This is the normal path for block writes on I2C adapters
  without I2C_FUNC_NOSTART,

- the buffer for that write cannot be allocated,

- the page of a windowed register cannot be selected, or

- a write is split at a page boundary and one part fails. The parts
  after it are not sent at all.

regmap_read() then returns these values, and regmap_update_bits() can
skip a write because the cache says that the bits are already set.

Use a common exit that drops all registers that were not written. Parts
of a split write that did reach the device stay in the cache.

Asynchronous writes are not changed, they still keep the new values.

Fixes: 815806e39bf6 ("regmap: drop cache if the bus transfer error")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 drivers/base/regmap/regmap.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index ead1e9bba8ea..c6921ef5c5c4 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1783,7 +1783,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 						     win_residue *
 						     map->format.val_bytes, noinc);
 			if (ret != 0)
-				return ret;
+				goto drop;
 
 			reg += win_residue;
 			cache_reg = reg;
@@ -1798,7 +1798,7 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 
 		ret = _regmap_select_page(map, &reg, range, noinc ? 1 : val_num);
 		if (ret != 0)
-			return ret;
+			goto drop;
 	}
 
 	reg = regmap_reg_addr(map, reg);
@@ -1901,8 +1901,10 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 	if (ret == -ENOTSUPP) {
 		len = map->format.reg_bytes + map->format.pad_bytes + val_len;
 		buf = kzalloc(len, GFP_KERNEL);
-		if (!buf)
-			return -ENOMEM;
+		if (!buf) {
+			ret = -ENOMEM;
+			goto drop;
+		}
 
 		memcpy(buf, map->work_buf, map->format.reg_bytes);
 		memcpy(buf + map->format.reg_bytes + map->format.pad_bytes,
@@ -1910,12 +1912,14 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 		ret = map->write(map->bus_context, buf, len);
 
 		kfree(buf);
-	} else if (ret != 0) {
-		regmap_drop_failed_write(map, cache_reg, val_len, noinc);
 	}
 
 	trace_regmap_hw_write_done(map, reg, val_len / map->format.val_bytes);
 
+drop:
+	if (ret != 0)
+		regmap_drop_failed_write(map, cache_reg, val_len, noinc);
+
 	return ret;
 }
 

-- 
2.55.0


