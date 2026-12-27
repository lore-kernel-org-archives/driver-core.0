Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383275;
	b=sYKXpU/0Iyj6yto1DaMZWCztLCqWg7UdRsMtLHMdG3Tl7qqeCmS3o2Bi5d3RatCAUxoM
	 1/z28BpV4CiYpDliF9/rcy1yLE024O5+hM75xuIXeoZVolX64z3/ym63LzUnXrFphsvaW
	 LyTWXPdtuhG/SZFu/ANKZRGwE47FIzqiZciLPEM3AeV1zaWw7iz2oKI6PHphluWzr88cX
	 vd4xwOHCicIue5bOyozXUw8zQU16waYbGMww018UHMJSnVFd8M/heBpoVY9DU99bgNRIC
	 X3mMj8fDKJLOOSD0e9bK3gQrLqzdTSyz1YrLb57Kanv95fm02c7GszGOZBthx8GmBUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
	b=4ddgJ6KMUTsPu8JciYCgpcibQ2PiUyP8GmSVOWbaWxwgbxcSrPolkthbC1n75DzWALw5
	 JUvP/2E/FLPzA02qzncSpklFM24umcwmZ38RW0pMAHyUK63zTGSPpJZSZso4PvT4J4ml3
	 DqyUbRDN9jdcmGYIgK0ehKwCPLORRpYRSRyguQcPAbJkUL53jFj1E7lfHKD2PRhE9yW1a
	 3juza4ZcwZeBY8Y+YNAGZ+vB0vDNYV2+WvAsrhjlQKPnyuLZYsGUMDBzAFM+5KsuIfMaM
	 q+eQJVBmjMh5ti53Eq3X+7w5kxZFhzolxf+CFH/oeGdBGnP9GXAhOOxwkpw6HYf7YXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D++3eftP;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA78606A697
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA78606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D++3eftP
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95270c9b52eso527473085a.0
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383274; x=1798988074; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
        b=D++3eftPfWEiBl/Gn27D+MQg44O9mvIt8H65vfWwJ2G5Td7fciPn8CjcnkV4c4PC25
         AmBpZikgJty6CWaWrh9f7yobyVDqQPG65ObbMQYnglrwwjVtzUHuztUtlaK9AjHvEQAh
         57TMVHgwsHcvs08K9qeFqZCGvS4qUoyDleMtdD0eV+IGBoOn53pfDIn/ltlnrartcI7W
         zncPioK7xcvj3LV3yBPUILq1hNu/+GJWX+fSmvyrvDQDRohwOkYFQnvl+qByDwLGU5aw
         tvJ9ww/FoDEtn8PmFu8dH7Zz83UVwOj2HO8ZH8Oex5DSnas2OEwNfZ/pPSsiec4GNJEH
         +VGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383274; x=1798988074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
        b=1CnLHjGlLSDY8smFRqiITL9FmhTRivo8tjV7PwBiFdBPHaTcyaNwUIUE2wOV9L3Bqj
         epduKLJWPlIwImBG7i7cdvkEytawlPx0inY1pDwtTNmRyOOM9lG13nJZvG7yElvsv+k7
         4nw0No/95UBXrzDvDBCCt7mpLb3+NIPH+PmHkE1TrwjeCgR/9/YeiG4cFDcuXcF1Wi4C
         /0DiTnj0SvGmtMCC6S9UoqwLJ5L/nEmapM2ZW0VExyeGmfu2PgC4IV7TqI275dEgp1GX
         ks9vfaqMinKtzCtQ+SieJ+E4A2Ynr9vi5sh6yNEuyl3Y+QVvoI4T3B80CdO+Ya/8TINa
         xX2g==
X-Forwarded-Encrypted: i=1; AL+hErFmGq07pVMUTwLz4VQTs0+qIPV7ZYTzGWWc4XBXtF3XzlokQy4EITezLqOopssLTQ+UW2SLN8wHsSNZdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFoOLdsnf8OM94fNnzU9iqVUcHXovZlSZt9P31XCbHHJhV2tlrF
	eD7KcnZ9XzaHldt17c7QZyYl9TDEKPuPVuBW4SPeJ6FEFHjLwvaGetI2
X-Gm-Gg: AZFdTZfLiQD5tN/AhkpXXi0vXz9QoFFBkL6mK07TALfvT0TSW56kpn6Mdy1w9mPkVns
	NhlhHYXlWlXfERo9THOdmrUbPCIyhz0l0ufqYk1/tGgNYZGmilGWteEcKZk6N1x4EhZgel10wkh
	PCfEH1/5Ws5oW9tCiHnCn0wsUu7AsH0bnfIDbKqd8d1R83SJpNgCjcXeOu69tXyQ0DYcT1m4Mbc
	4pVPsMJUjB+SGj5+0L5Ug6obI/8y//aVQ5xe/16ipNOqHN0EwbwVQAvfyDbyPsuVr+0N6csYCIs
	vR+6z+dDTVlJ9n9NC6kRQQ1OqaMkgyBm/vvlOZ4oqkmpP9RYWaU0PqtLnzQAgphKSuMhUegGI4H
	h84aTMRAU61XUZPXFONoVnuYBiJDW0Uxk2HNCxTNf1KMTqVuJX3xT1+LAV8PmK63PK7eBI+aqpY
	cAPB85xMzhYGshHFk59CZk7jY/SlV1EiMlH0ASRR+qrwO2B7uU1mAHbw1IWIMBcns7Q2NZ2/fJJ
	ULwzmVy2TuRM0wjvh3/y2yas3D3mve7ldIgcBHNx38YC84vmSSSByYIMQJdtJKANkqwkF2y+I2n
	zifpM7bNTJlsONkyNRD7qW4DmzERBFbvSQ0frfB6oIBzzxdHUZVWQPTOwYNsAgBQuxAAECMw5dA
	/cVpnPMBd1LWuNS4SHBI2nUfLWME72YO/IuwCuCuLgx7btm5RRrk=
X-Received: by 2002:a05:620a:f03:b0:955:58a1:57de with SMTP id af79cd13be357-9562ad91079mr3074490085a.32.1798383274057;
        Sun, 27 Dec 2026 06:54:34 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:33 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [RFC PATCH 3/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 09:54:28 -0500
Message-ID: <20261227145429.71634-4-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

Every property of every node has a file in /sys/firmware/devicetree
from the moment the node is attached. Hardly any is ever opened: after
booting Debian 13 on arm64 with the devicetree of a phone, none of the
17659 files had been looked up, and only the directory of the root
node, with 7 of them, had been listed.

Make them lazy files of sysfs. lookup() finds the property of that
name, populate() goes through the properties of the node, and sysfs is
told when a property is added, removed or updated. The rest of the file
handling goes away, with the search for the name that a file was
created with.

The callbacks use properties outside of devtree_lock. sysfs calls them
under the mutex that the report of a change takes, and a caller that
frees a property after of_remove_property(), as pseries does, gets
there only after that report. Files are found with strcmp() like sysfs
finds them; of_prop_cmp() ignores case on SPARC, so an update that
changes the case of a name reports both names.

With the devicetree of an SM8550 phone (3591 nodes, 17351
properties), sysfs has 17600 kernfs_nodes less when the system is up,
and 2712 KiB less in use. Files that were created stay, so a system
on which something walks all of /sys/firmware/devicetree ends up where
it is today.

One thing changes for user space. A property and a child node of the
same name cannot both have it in sysfs, which dtc warns about
(node_name_vs_property_name). When a node is attached the child is
renamed to "name#1", as before. A property that is added later to a
node which has a child of its name was renamed so far, and has no file
now; a message says so. Two properties of the same name in one node,
from a broken blob, were "name" and "name#1"; now the first is found.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c       | 178 ++++++++++++++++++++++++++++------------
 drivers/of/of_private.h |   3 -
 2 files changed, 124 insertions(+), 57 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index cf12396ae..68a86ec06 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -34,8 +34,84 @@ static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
 	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
 }
 
+static int of_node_create_property_file(struct device_node *np,
+					struct property *pp)
+{
+	/* Important: Don't leak passwords */
+	bool secure = strncmp(pp->name, "security-", 9) == 0;
+
+	return sysfs_create_lazy_priv_bin_file(&np->kobj, pp->name,
+					       secure ? 0400 : 0444,
+					       secure ? 0 : pp->length, pp);
+}
+
+/* The names of files are case sensitive, of_prop_cmp() is not on SPARC */
+static struct property *of_node_find_property_exact(const struct device_node *np,
+						    const char *name)
+{
+	struct property *pp;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&devtree_lock, flags);
+	for (pp = np->properties; pp; pp = pp->next)
+		if (strcmp(pp->name, name) == 0)
+			break;
+	raw_spin_unlock_irqrestore(&devtree_lock, flags);
+
+	return pp;
+}
+
+/*
+ * lookup() and populate() use properties outside of devtree_lock. sysfs calls
+ * them under the mutex that of_node_property_changed() takes, and a property
+ * is only freed after of_remove_property() has called that.
+ */
+static int of_node_property_lookup(struct kobject *kobj, const char *name)
+{
+	struct device_node *np = container_of(kobj, struct device_node, kobj);
+	struct property *pp = of_node_find_property_exact(np, name);
+
+	return pp ? of_node_create_property_file(np, pp) : 0;
+}
+
+static int of_node_property_populate(struct kobject *kobj)
+{
+	struct device_node *np = container_of(kobj, struct device_node, kobj);
+	struct property **pps = NULL, *pp;
+	unsigned long flags;
+	int i, n, max = 0, ret = 0;
+
+	/* Files cannot be created under devtree_lock: take a copy of the list */
+	for (;;) {
+		n = 0;
+		raw_spin_lock_irqsave(&devtree_lock, flags);
+		for (pp = np->properties; pp; pp = pp->next) {
+			if (n < max)
+				pps[n] = pp;
+			n++;
+		}
+		raw_spin_unlock_irqrestore(&devtree_lock, flags);
+		if (n <= max)
+			break;
+
+		kvfree(pps);
+		pps = kvmalloc_array(n, sizeof(*pps), GFP_KERNEL);
+		if (!pps)
+			return -ENOMEM;
+		max = n;
+	}
+
+	for (i = 0; i < n && !ret; i++)
+		ret = of_node_create_property_file(np, pps[i]);
+
+	kvfree(pps);
+	return ret;
+}
+
 static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
 	.read = of_node_property_read,
+	.lookup = of_node_property_lookup,
+	.populate = of_node_property_populate,
 };
 
 const struct kobj_type of_node_ktype = {
@@ -44,19 +120,31 @@ const struct kobj_type of_node_ktype = {
 };
 EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
 
+static bool of_node_name_taken(const struct kobject *kobj,
+			       const struct device_node *np, const char *name)
+{
+	struct kernfs_node *kn = sysfs_get_dirent(kobj->sd, name);
+
+	if (kn) {
+		sysfs_put(kn);
+		return true;
+	}
+	return np && of_node_find_property_exact(np, name);
+}
+
 /* how many names safe_name() tries after the original one */
 #define OF_SAFE_NAME_TRIES	16
 
 /* always return newly allocated name, caller must free after use */
-static const char *safe_name(const struct kobject *kobj, const char *orig_name)
+static const char *safe_name(const struct kobject *kobj,
+			     const struct device_node *np,
+			     const char *orig_name)
 {
 	const char *name = orig_name;
-	struct kernfs_node *kn;
 	int i = 0;
 
 	/* don't be a hero. After 16 tries give up */
-	while (i < OF_SAFE_NAME_TRIES && (kn = sysfs_get_dirent(kobj->sd, name))) {
-		sysfs_put(kn);
+	while (i < OF_SAFE_NAME_TRIES && of_node_name_taken(kobj, np, name)) {
 		if (name != orig_name)
 			kfree(name);
 		name = kasprintf(GFP_KERNEL, "%s#%i", orig_name, ++i);
@@ -73,73 +161,62 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 	return name;
 }
 
-int __of_add_property_sysfs(struct device_node *np, struct property *pp)
+static void of_node_property_changed(struct device_node *np,
+				     const struct property *prop)
 {
-	const char *name;
-	int rc;
-
-	/* Important: Don't leak passwords */
-	bool secure = strncmp(pp->name, "security-", 9) == 0;
-
 	if (!IS_ENABLED(CONFIG_SYSFS))
-		return 0;
-
-	if (!of_kset || !of_node_is_attached(np))
-		return 0;
-
-	name = safe_name(&np->kobj, pp->name);
-	if (!name)
-		return -ENOMEM;
+		return;
 
-	rc = sysfs_create_priv_bin_file(&np->kobj, name, secure ? 0400 : 0444,
-					secure ? 0 : pp->length, pp);
-	kfree(name);
-	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
-	return rc;
+	/* at early boot, bail here and defer setup to of_init() */
+	if (of_kset && of_node_is_attached(np))
+		sysfs_update_priv_bin_file(&np->kobj, prop->name);
 }
 
-void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *prop)
+int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
-	const char *name;
-	int i, rc;
+	struct kernfs_node *kn;
 
 	if (!IS_ENABLED(CONFIG_SYSFS))
-		return;
+		return 0;
+
+	if (!of_kset || !of_node_is_attached(np))
+		return 0;
 
-	/* The file has the name of the property, unless safe_name() renamed it */
-	rc = sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
-	for (i = 1; rc && i <= OF_SAFE_NAME_TRIES; i++) {
-		/* The file must go, the caller may free the property */
-		name = kasprintf(GFP_KERNEL | __GFP_NOFAIL, "%s#%i", prop->name, i);
-		rc = sysfs_remove_priv_bin_file(&np->kobj, name, prop);
-		kfree(name);
+	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
+	if (kn) {
+		if (kernfs_type(kn) == KERNFS_DIR)
+			pr_warn("Property %s of %pOF is hidden in sysfs by the node of that name\n",
+				pp->name, np);
+		sysfs_put(kn);
 	}
+
+	of_node_property_changed(np, pp);
+	return 0;
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
 {
-	/* at early boot, bail here and defer setup to of_init() */
-	if (of_kset && of_node_is_attached(np))
-		__of_sysfs_remove_bin_file(np, prop);
+	of_node_property_changed(np, prop);
 }
 
 void __of_update_property_sysfs(struct device_node *np, struct property *newprop,
 		const struct property *oldprop)
 {
-	/* At early boot, bail out and defer setup to of_init() */
-	if (!of_kset || !of_node_is_attached(np))
+	if (!oldprop) {
+		__of_add_property_sysfs(np, newprop);
 		return;
+	}
 
-	if (oldprop)
-		__of_sysfs_remove_bin_file(np, oldprop);
-	__of_add_property_sysfs(np, newprop);
+	/* On SPARC the names may differ in case, which makes them two files */
+	if (strcmp(oldprop->name, newprop->name))
+		of_node_property_changed(np, oldprop);
+	of_node_property_changed(np, newprop);
 }
 
 int __of_attach_node_sysfs(struct device_node *np)
 {
 	const char *name;
 	struct kobject *parent;
-	struct property *pp;
 	int rc;
 
 	if (!IS_ENABLED(CONFIG_SYSFS) || !of_kset)
@@ -152,10 +229,11 @@ int __of_attach_node_sysfs(struct device_node *np)
 	np->kobj.kset = of_kset;
 	if (!np->parent) {
 		/* Nodes without parents are new top level trees */
-		name = safe_name(&of_kset->kobj, "base");
+		name = safe_name(&of_kset->kobj, NULL, "base");
 		parent = NULL;
 	} else {
-		name = safe_name(&np->parent->kobj, kbasename(np->full_name));
+		name = safe_name(&np->parent->kobj, np->parent,
+				 kbasename(np->full_name));
 		parent = &np->parent->kobj;
 	}
 	if (!name)
@@ -166,25 +244,17 @@ int __of_attach_node_sysfs(struct device_node *np)
 	if (rc)
 		return rc;
 
-	for_each_property_of_node(np, pp)
-		__of_add_property_sysfs(np, pp);
-
 	of_node_get(np);
 	return 0;
 }
 
 void __of_detach_node_sysfs(struct device_node *np)
 {
-	struct property *pp;
-
 	BUG_ON(!of_node_is_initialized(np));
 	if (!of_kset)
 		return;
 
-	/* only remove properties if on sysfs */
 	if (of_node_is_attached(np)) {
-		for_each_property_of_node(np, pp)
-			__of_sysfs_remove_bin_file(np, pp);
 		kobject_del(&np->kobj);
 		of_node_put(np);
 	}
diff --git a/drivers/of/of_private.h b/drivers/of/of_private.h
index 895f868b4..a690d522c 100644
--- a/drivers/of/of_private.h
+++ b/drivers/of/of_private.h
@@ -146,9 +146,6 @@ extern int __of_update_property(struct device_node *np,
 
 extern void __of_detach_node(struct device_node *np);
 
-extern void __of_sysfs_remove_bin_file(struct device_node *np,
-				       const struct property *prop);
-
 /* illegal phandle value (set when unresolved) */
 #define OF_PHANDLE_ILLEGAL	0xdeadbeef
 
-- 
2.47.3

