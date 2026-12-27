Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383198;
	b=bOkBVLvHWc5qe6ellXtk7LjHdfKvQWuk2ITlQYwFCxyFWBgC57BQnrPKbK9Q80rTORAq
	 yfWLd6mRU+I+kd4Ykun4DaTtCVFTHLq9SvOTzm2EkgOSU6XgMzIv8CYAj1GbFkC3eA1Y+
	 ZYcrO1K/EcwAP5AOHtkbE8D+gUcRAivMDKwKOppn2+Jdn467vVeGCq2JZJLYrlfk8Bx/R
	 eNXxPW7ovfVRiaOYHnQCGjjjWSmeUIpPtFyYijeCzpzoZ/GTw0NdXjHxecCP6JXa7MYST
	 SvisoE6x6cwwxCtaqUZKwO2pYOsQ/3GBGb9/5x2hgk3et1NURfvFqQSpqwMKgl661yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
	b=qu6ybExPm1mUSKxx2mi0diOYF97tbqfseSU3PN9HM2sb58aXbdyOPLtd22xYQU7ZNkq8
	 iEoA3QKKxRuActwIM+EhuCH6gIdVV88PyUEnJERqdDoPvEwLgbQHT5zp9oOfbCL3lfyXO
	 0rPSGpgGH93alss9BNLp4vuzpwqQAs8y0QVZQaB9hxq3E0LsM3BtXTyOFib63FhukqiFG
	 yRF0/fuwOCBIXnUw4siKWk1TlMtRKc2ZmOqHOrNq4o1VVWyPJr+woY1XRWiT4RIBMaSBi
	 ulYikxSbLO3xd0LZMs5HE4NnijkL8FOz/V9JP2NocavWL+1JAylm0Vvdd+LxH0igHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSaj5V3T;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595A3606A333
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSaj5V3T
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-953020da262so711766885a.2
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383196; x=1798987996; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
        b=dSaj5V3T/O+AdwEpJpgvebkYrQ5GTB3JpRoHo2x43q84uoYKPIaywy8vwbbvIBscYy
         3koJYXEXkj2qU+QWmp4jTShGRfHSFEre8htQkdHOXGKPPDYymjHYNjBSenUAlu01hDml
         LqUE65cH/+OZvdaoscYpxNmAaiKjgZyKXnN4lGjZjdSUM6v9kXy2ZpsN4cYMy8QX/06U
         TVx9TPLVwoLHWKkxixHMahx5RivM1QhpheHcxSjjTeN55e+gASfDvuN1K8RtraEr3E+u
         ZdVJnWA4DT4pMEiww/LD+rAfHq7HYVjGdq668t3QHlKl9NpKcC4POUQkmgPlUNMuciuj
         ItEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383196; x=1798987996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5v+ZvOLkGKHRrQ8JupC14wGwADfHLBQoNvyxIsXGnqU=;
        b=loTzQhAOsPJdk6ma8/u5txcIBkQ1ViUSCJCM1+KULrr1B455lnRhbC7zZ3KDLkIKhK
         nLI917WDZgvds8jFgIz13osMCFmd5D2NcI+daRFNxnXp/4jHVg8Q2Ivayw+x4Ar5Qo1z
         /R1amrCps/F3x6xA5ro7nJFL0ROaYRe7O6kOjB2PYSNl3XUtOv2i1d2B7kJy1dDLVhvy
         OfJHUdOvfC+IknBGHYH6T19tdbj/k1nTn+3wOVN0Y1skmv6cqvdJSKSppKce6hntDjbo
         FLWE/tCE5lTF/KW43HnEOic3IH1NIGOZoQLN+14Znf34w7Gl90CbAXW+j67vTr66dcni
         hVWQ==
X-Forwarded-Encrypted: i=1; AL+hErGCzvYKuwIkF/0oPF4CPrS1doZpzbgnf3GTZd+/QsMj4FcsdZW9jyfsGVRn/BMjg5bFglZ4t8v921pQrA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKMv4iJ1QlKzrBlkdkfpqyfCQ7wMjjIPbWplMcwG9DwPRt3ORD
	34BNwdZKnWfQGQTthfgKw/aEMplrHnwxGzCaMrX6IbcFUt8lHmggsiws
X-Gm-Gg: AZFdTZcbx6ledXiSG6bPznXIdt89ZuyTpPXJljTfE9s6TT/+K+VeQsLF1lSiV/yVdJc
	irOQVITdbyD0L309n+BVxIjtrxClxhQeSm55e4NYF+jLHvPX9OXJZ1ezM4ZMIZPeZoWHk89zHdY
	M2HEhrnQItqpPpPbhfyatWg2bhU7/fORRvHxMdgGxsW3Sw+Wh8KOd2ScjfNKLzI1ZZsSD9I0U+p
	IEuCxmBxgCMEOQsgenZnbeZ+wWuWlTFFY0SURFj/6jt/P1qFYezCaXND4KI1D+daXZ+lrqU9qur
	F5o2aEkshaZgn1KizQ+gLqTJJgjbGnjBi11v0IYfrBk5ujsUDYc0kto1tlcSS52P/somfiYAf9B
	8K/CSQxJd+boxrOJibz9Vg+AFTZAXOI1sHSU1ZW/Ukt6X78HDYfDirybhW3D5LN/l33EyFNrbOV
	yGtDx3ant5B0tEZdu7QHxzvoXb92+RPwl62HDe6FIqhs5XlrkIDLU110JrRiUIW07zj8RL5WzWm
	KrYwfuD+oH+ebSpZE7364Pyoq6sfzQeOnFo3/5xTjoHCmftqMN+eBgX2/aIzsMA/EavWiB3Xpe3
	EgyLVGz2qDwU3BM2GZ0IXTSwJLjYlKcCeKblrUzSvgYC+fmY65XhfcSsidc/2GfuUWf1x4eMh+S
	bl3mZQmEuPVVYmI/FXtRVQ+Gd3V+nqYZes5onp3s6+WBQLDvecc4=
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id af79cd13be357-9562ba34380mr3327874185a.69.1798383196350;
        Sun, 27 Dec 2026 06:53:16 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:53:15 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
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
Subject: [PATCH 2/2] of: Drop the bin_attribute from struct property
Date: Sun, 27 Dec 2026 09:53:12 -0500
Message-ID: <20261227145312.71222-3-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145312.71222-1-zhangfeionline@gmail.com>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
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
from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC. The name of the
file is not kept either: to remove the file, try the name of the
property and then the names that safe_name() may have given it,
OF_SAFE_NAME_TRIES of them.

The pointer that identifies a file is the property. The file is gone,
and all reads of it have returned, before of_remove_property() or
of_update_property() return, so the pointer is not used after the
caller frees the property, as pseries does. For that reason the names
for the removal are allocated with __GFP_NOFAIL.

Nothing changes for user space. On arm64, with the devicetree of an
SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
reserved at boot for the unflattened tree, and the kmalloc caches that
had the names of the files have 272 KiB less in use.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c  | 54 ++++++++++++++++++++++++++++------------------
 include/linux/of.h |  3 ---
 2 files changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 7f97e28d0..cf12396ae 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -26,18 +26,26 @@ static void of_node_release(struct kobject *kobj)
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
+/* how many names safe_name() tries after the original one */
+#define OF_SAFE_NAME_TRIES	16
 
 /* always return newly allocated name, caller must free after use */
 static const char *safe_name(const struct kobject *kobj, const char *orig_name)
@@ -47,7 +55,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 	int i = 0;
 
 	/* don't be a hero. After 16 tries give up */
-	while (i < 16 && (kn = sysfs_get_dirent(kobj->sd, name))) {
+	while (i < OF_SAFE_NAME_TRIES && (kn = sysfs_get_dirent(kobj->sd, name))) {
 		sysfs_put(kn);
 		if (name != orig_name)
 			kfree(name);
@@ -67,6 +75,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 
 int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
+	const char *name;
 	int rc;
 
 	/* Important: Don't leak passwords */
@@ -78,30 +87,33 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
-	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
-	if (!pp->attr.attr.name)
+	name = safe_name(&np->kobj, pp->name);
+	if (!name)
 		return -ENOMEM;
-	pp->attr.attr.mode = secure ? 0400 : 0444;
-	pp->attr.size = secure ? 0 : pp->length;
-	pp->attr.read = of_node_property_read;
 
-	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
+	rc = sysfs_create_priv_bin_file(&np->kobj, name, secure ? 0400 : 0444,
+					secure ? 0 : pp->length, pp);
+	kfree(name);
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
 
 void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *prop)
 {
-	if (!IS_ENABLED(CONFIG_SYSFS))
-		return;
+	const char *name;
+	int i, rc;
 
-	/* safe_name() failed, there is no file */
-	if (!prop->attr.attr.name)
+	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	sysfs_remove_bin_file(&np->kobj, &prop->attr);
-	kfree(prop->attr.attr.name);
+	/* The file has the name of the property, unless safe_name() renamed it */
+	rc = sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
+	for (i = 1; rc && i <= OF_SAFE_NAME_TRIES; i++) {
+		/* The file must go, the caller may free the property */
+		name = kasprintf(GFP_KERNEL | __GFP_NOFAIL, "%s#%i", prop->name, i);
+		rc = sysfs_remove_priv_bin_file(&np->kobj, name, prop);
+		kfree(name);
+	}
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

