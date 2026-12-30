Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643902;
	b=tm+832tSBCFmOAyQ9lqOrGfKBhWvu5CVqCkqyzAgL4/+7/sc32nRXXQ8q97hur/RHeCp
	 +eJ0IaPrzK9p89uPDwC/caQpeaSuJnfCX/ODAOLYRfvsZxkwxbnyqoLZzrTHa1b6ZMX9d
	 LDqjL8xBjk+wdKNPR7YrZYJWoOloWe8cCkWjzkIGCpT133vVYk/vKsUdWOBGB9dJ0P0FL
	 2YVcSq861irNXgMu3vQv+g7VnSdMzlfYX3glT8SFzch5xUmsM1lPhl69OsxLcIBGKqjsb
	 5b4a/HqQs43HVTaxlU/JevWi/a6Bevi6Y4GVZfMmWhh28l6JukCA8nv2Sjpzn3ZxuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
	b=bfdBuP8HM6S+O8E/olMajKjOy7yhfiNeshQyEK6z90T0L6DRzmY0T8r/b484OpleEe4B
	 akJtaRVCMMHicPonhABlv2wFgOPjRFUCeSRM6qI2Ckwz5f5yiLboBxULsku6X9qjUFawt
	 ID6YK86ElxsiEgYEVO47eO3Lp3G2oU/qGfw9tqpVfv80EDGzrKn/UGEJpHHfbNaNEc67q
	 OFIA7YuoivaeJb0/HxCTnzrZ400zpsRm9xNZ1+WHB1kTmTzCYuupTO5MOWDfM3FRqGxph
	 HxtjhBgOV/LO5pi8sKaPzledUPrsyYkA0eyvdBDw6E0MBrx7trqUVjyLp9zJrOYhutQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JljopySa;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C79606A695
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C79606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JljopySa
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953962ef897so695539785a.2
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 07:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643901; x=1799248701; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=JljopySar6/G/CDReMw9sCgB8VruNRtGTi606vIucOIa/hYOMiqmQqAQz4zEA58HO+
         fXe285y2jc6+NVpu4hrmiZ8N+Ixvk1PvwN64GlbTR70yMNrJ2LScEdqy0ZCib0UNLg+Z
         2OEcEY4kt51z1eF3V3mmvRoNY66DmE69/s30DAeFaPg8GptEQcYim9gpznNc12NnI4Pr
         jRoAJrSM46CgGrdFEKyeCb/6SyGKbgQtrxE3tCPn9WQ1+1F0Bg5cqGg951AniEE5k/RA
         YYlIUf/AOpHTLTY5EvWWBuQsukMR47XcQBElJz06Ag35bY8YcXcQ6RyF82Rc4hz0oDZ3
         Tulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643901; x=1799248701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=X4+qETiSm03H+jAOldZlyxLcXWpyS5sveNSkD8SI6YLRtYbZ0yIkJTAmdCtpYw1YGE
         ja+c0x8T54QmnmBSVsC/VysJ7ka2osl6yTlnHgENkUcSwlzBrwCV1rdu36xaWbk4WIoX
         I6tvgPkP1WtN/DOFHz1RIvYOTt5qym0exw9HFGMuagHpJOkiTFcvfmNFwmimQ9RzTmk4
         I09tMReyDFmdjjlYJJz55NFrnCDwjzQkgX/DTyj0BSPbBi8F1Y/2tmv4poLP0NOpVwJf
         j7dGCn+TNlT+t3pbblGFTRbenXPfs5IGdaMz3nvxQYoWFb7zcy/RlQ8j1EoNaYMjEUxu
         1WmQ==
X-Forwarded-Encrypted: i=1; AL+hErGMIbsiiJ2UtywcYYkigmGR+9E/YadcQc8byyp4iBhgbeEOTwXQcs/XJwVXy13e824jJ1w33Tm2idkQ1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+grCDRdkZqWqT7ye2tiI/+EJtSBT2Y2lijdhk7cuITII20Rou
	EcKAfGxjsLntMq7t4MCtQm0lrSoBgBHASUJBWbjYGABrkuQovVvLlKW+
X-Gm-Gg: AZFdTZfFOfMLQdUFCRH4RvLjhqkh2eEAAppii9qcA56zxrkpoMqOQMbG8hjRwkuMDJz
	jKTF1rXrwDLaQy4Rn6zQY3duq/f8+OFp+AG+blJzPGEnUvNyY+wzl2wHwyECHbJgvYBOs7WjoYy
	laqfYrJ58vT7VLVK28twzitN6FcbTQ1cDm2LJsSvzs3lSglwkqNs9/Z/LfMqhEDbppF4gHFG7mu
	1RZ59x+DMUmRz8gi2rJ3HVIIe7tW6r3WYowFVp3j/DTc+y3TX0ZIxOm/a+oRf6jvLsvODBbhmNo
	zUiu3H4HQzzp0Oe3vj+bcJVmFmHQpKQMt4O5d3xWTXPIPuOadgTpipOXknkCt7X2ymntbcPHvsS
	UJTZWZwZHrszDvirj6L7h0DBgdvMbotkvPjrBo6c5RPaKNCtTV/4Q+Bw2oZd4OD2V6/017rBqj9
	iUJFDfO7vJvsxX6tTWagCRRYRdgeAS3bNVJcyKH/1T8z0rN6MkAR1hQoi+sBw3CM7s3ORkWMdRJ
	w2Rt0uws9yDQsgxd5143FFUqVXvAsEcaeoMxpoZQDpQ4t67mWw+48Cc0MDllrokcz0Pl2u2ErrT
	kqEjXNlTgQqY15RHKtS3QbmfVCRvfXCMfIWsBo8OkmRYSq+9wIVjpf5eG5TDL6jGmDaycbQWpts
	I4zmR7Pb1phNV5p5f7VetaS14fbTAInxfFYYGuA2KotsAlA+0S7I=
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr4463136585a.83.1798643901439;
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 3/3] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:18:16 -0500
Message-ID: <20261230151816.77175-4-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230151816.77175-1-zhangfeionline@gmail.com>
References: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

Every struct property embeds a struct bin_attribute for its file in
/sys/firmware/devicetree, which repeats the name, the length and the
value of the property.

Use private binary files of sysfs and drop it. struct property goes
from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC.

The pointer that identifies a file is the property. Nothing records
any more whether a property has a file: sysfs_remove_priv_bin_file()
leaves alone what was not created for the property, such as the child
node that had its name.

The file is gone, and all reads of it have returned, before
of_remove_property() or of_update_property() return, so the pointer is
not used after the caller frees the property, as pseries does.

Nothing changes for user space. On arm64, with the devicetree of an
SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
reserved at boot for the unflattened tree.

Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c  | 43 ++++++++++++++++++-------------------------
 include/linux/of.h |  3 ---
 2 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 42a0356c9..3dd8d95bf 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -26,19 +26,24 @@ static void of_node_release(struct kobject *kobj)
 }
 #endif /* CONFIG_OF_DYNAMIC */
 
+static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
+				     char *buf, loff_t offset, size_t count)
+{
+	struct property *pp = priv;
+
+	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
+}
+
+static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
+	.read = of_node_property_read,
+};
+
 const struct kobj_type of_node_ktype = {
 	.release = of_node_release,
+	.priv_bin_ops = &of_node_priv_bin_ops,
 };
 EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
 
-static ssize_t of_node_property_read(struct file *filp, struct kobject *kobj,
-				const struct bin_attribute *bin_attr, char *buf,
-				loff_t offset, size_t count)
-{
-	struct property *pp = container_of(bin_attr, struct property, attr);
-	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
-}
-
 /* always return newly allocated name, caller must free after use */
 static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 {
@@ -79,9 +84,6 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
-	/* Without a name there is no file to remove */
-	pp->attr.attr.name = NULL;
-
 	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
 	if (kn) {
 		sysfs_put(kn);
@@ -90,15 +92,9 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 		return 0;
 	}
 
-	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = pp->name;
-	pp->attr.attr.mode = secure ? 0400 : 0444;
-	pp->attr.size = secure ? 0 : pp->length;
-	pp->attr.read = of_node_property_read;
-
-	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
-	if (rc)
-		pp->attr.attr.name = NULL;
+	rc = sysfs_create_priv_bin_file(&np->kobj, pp->name,
+					secure ? 0400 : 0444,
+					secure ? 0 : pp->length, pp);
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -108,11 +104,8 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* The name was taken or the file could not be created */
-	if (!prop->attr.attr.name)
-		return;
-
-	sysfs_remove_bin_file(&np->kobj, &prop->attr);
+	/* Removes nothing if the name was taken when the property was added */
+	sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
diff --git a/include/linux/of.h b/include/linux/of.h
index 44d83133a..ae28613c8 100644
--- a/include/linux/of.h
+++ b/include/linux/of.h
@@ -36,9 +36,6 @@ struct property {
 #if defined(CONFIG_OF_PROMTREE)
 	unsigned int unique_id;
 #endif
-#if defined(CONFIG_OF_KOBJ)
-	struct bin_attribute attr;
-#endif
 };
 
 #if defined(CONFIG_SPARC)
-- 
2.47.3

