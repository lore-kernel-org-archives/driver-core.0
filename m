Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643902;
	b=TtvTO2EthE7JAB/R2xlWkRew5VQ9X/GN1WNXlsvULpl+7YJxGzvqwHJ8RhVrHozL1rM8
	 MdI2GpZR36CGdot4uVSKPqnsU0yJzoX2OkAmg1RlgqzlF1ixKdvCbHbuY8Sr779riQh0P
	 JI6B1F7otCqkqZ9ejBQJTR8l9otb5o1MhB00f2XN+/fTjT1hGzs7ajliLVKcPwvgdH6rh
	 TfhYYCRsgtl+bRYUJP1BXlgijCQw77WGCqT0yDPSq4MqX2T7UV1ce+STggXuGmz+CDIhX
	 c1Tg/UodhMfIVYosof8YDAn26btBEXIDPTzeNxxtxj/zfmXRqbakcxYI8A8NgFwG8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
	b=08mGf9ZzxWOkS8qoukjoUySzrxKC7725t1lJO2hN9k95s2u9P14yeKXvPFRvqKfeQNhC
	 Or69ILUGP6juY/h7fntPqUm5COQ+6Aty24mVLVByrnu7V1AjoMmEtIlCcqdMh5uW+uxL2
	 vaUE41y7v1P4GtZ24ZOfXfB2K52+BgalvwE+gYndct0akOcdR0EsBFNu5sIF2YsSw0y6V
	 ZrFleR1mO4vQ7ky2fhmJnxRbaSD7A7jw71ZZJpLYaaeCWOPuyzOKGfLVyb7mXmYTa1L59
	 ZFy1wAnq5NV5an2HeanazLiTfSeX4yryRjueBatd16CooVjU95o7TmnYBa7BiewdNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWdrKCE;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0B6606A683
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 15:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuWdrKCE
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952e98a9400so847525985a.2
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643901; x=1799248701; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
        b=QuWdrKCEOZGLOd36AKV219s/eh964qiVHhG2KUshHoEw8XwCS9X9NNQj2b1Sc7Ac1g
         wWhIYj8lgbdchlmc4xjS/NzbqZlS2MfFNTx2khDG/OVHWHNX2HeMCAS3Rint2hyKCVoi
         eGf6L6AM+surUqrDPIsxEuf07cyl304x4wvsFl6q/VRPQhTLEJyC8cOEtKRM6V7JY1tC
         6mkLeDvhBgNzgEmzczPIuTKJB7F+WHz0CeSwzaNmgpg0DWpy+d7nboZPnCMdV+x6YSOp
         BjmRMwlkjbHJosswbn4RyUzXOfUjvtk4rvdyeNBT7jz96P9uoMKRZ/iyeSXmNfycOA+R
         B4uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643901; x=1799248701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
        b=2Bnwc4FiVEEIX+n0cFp7kDFK3oXDJslG8jFW/k89bq4Ms1jdnCt40ds0nlXU4ghbTJ
         2IIrPmKujJffSMnEvQjiBTVVbhiFlOls8DICPyf600rJlpqpkfSIs/BJZL6OXFZQsPRE
         WPgg6eAwnXNvuNf2NaV3PvWpUxol5oxEh5WHGmm92l3UHdJ8/xoinT3mae1/2+U7IN3B
         jAoy8d0FNuKj2PuthTf7qQ2hBpUkORbxOhgJaxt9QUE1cXMgHM3qudAj04p3kkVpoXK0
         ySfLwzT+08HGlRl6SW2tRVWFl5gB6gP8x7Ajca2WOUuqNryUL5C7M8vuiwfZUrKZRhR6
         VaPQ==
X-Forwarded-Encrypted: i=1; AL+hErGNE2g5y6nqoN/Fv+9URJ1BpiOvwX1MegIO37IS6CQ29Iv3NqwWKCfXvCv8TaNyb0SboptLAfNXJLaVQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEG+G+TWFgVsM98T+uPqWMXTq1CyjYXaWFe7ybJ4qCGVMOIwv11
	S1oNVxm9kx4MIXDbAHDo01Fd2FQYGT48t0GMlVroP09OJAUbddeP5VnH
X-Gm-Gg: AZFdTZezsANKeFJuRcSqWqR5w7mspPKBUwv/5XJM/jSe03tPxUTChf2DQS8HpIx9Rth
	ay9HRUtW6fevAgQSxzY+JfDcDQ897YQaA4TiYfBsoMFgxGC7VkAlg+yuws6Zn0ZZ4KWikV5VtUf
	Jf9jV7UtBvggHToGOYzPAaHCmTmdMQuQ6f5huJQtUOXixoGaQ6+JVTwJVDDl7y4XtlFcJfGhlux
	iYvJ9uXE/kdfHjapvYcv1bJlKkKGK1I9CBn8onTupgJl/bm3453jqFgn4PR6Qfa7N1DxTIW4l63
	W8RdyGe7GE69du8bV3ZyYB+1DbJA562vA/B4WAK/ZeWO7kCTlaYkx89lLomd9IY4v4ANndm1M3h
	tFY5vxDfOQ23tGznpsguQiMMomkXkluX6HWnIEfMXiJMraGhPqPBP+s/3PPqJo9BmLE51UKGO5g
	WWj3r21WSvkhWgaiaPJHEaXypPeMEUZiJ3SqcAigEIDWtItSvvxfg078MBcwyKDVULijg+MuWEa
	YoNbm2ltNRB2hxL+QKOSJ4jHQNk9BIVsNInducGu9guJKT9GCsgxm4VjierOpIyl0OnDX4eIE5V
	s0wLDNKyI3N3ioMlnD4FKSZPhKYFYAFKh5fTr8xj1K1vKklpxQGgl+AO7N9pqXbeXkQ//59fpvl
	aEDDU0yORxi0Dug3QyhYPaJIJ+Dsn6g9JloyNgRHs/ZjG90SeGDg=
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id af79cd13be357-9562b36677fmr4712598685a.16.1798643900548;
        Wed, 30 Dec 2026 07:18:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:20 -0800 (PST)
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
Subject: [PATCH v2 2/3] sysfs: add private binary files
Date: Wed, 30 Dec 2026 10:18:15 -0500
Message-ID: <20261230151816.77175-3-zhangfeionline@gmail.com>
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

Every binary file in sysfs needs a struct bin_attribute, 72 bytes on
64-bit, that lives as long as the file. That is wasteful for an object
that creates its files from data. The devicetree has one file per
property, 17351 of them for an SM8550 phone, and struct property
already holds the name, the length and the value.

Add binary files that are described by a private pointer of their owner
instead. sysfs_create_priv_bin_file() takes the name, mode and size of
the file and that pointer. Reads go to kobj_type.priv_bin_ops->read(),
which gets the pointer, and are bounded by the size of the file like
the reads of a bin_attribute; sysfs_kf_bin_read_count() has the code
for both. sysfs_remove_priv_bin_file() only removes a file that was
created with the same pointer, because the name may belong to something
else, for the devicetree to a child node. The lockdep class of the
files is in the priv_bin_ops, so that every user has its own.

The files are read-only and cannot be mapped, which is all that the
devicetree needs. Converting it saves 1216 KiB with the tree of that
phone.

A smaller struct bin_attribute was considered, but it would still
repeat for every file what the property knows. Creating the kernfs
nodes from drivers/of would go around sysfs, which nothing else does.

Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 fs/sysfs/file.c         | 107 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/sysfs.h   |  38 ++++++++++++++
 3 files changed, 139 insertions(+), 7 deletions(-)

diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 02b98c109..adcc00970 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -79,22 +79,30 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
 	return 0;
 }
 
-static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
-				 size_t count, loff_t pos)
+/* limit @count to what is left at @pos, if the size of the bin file is known */
+static size_t sysfs_kf_bin_read_count(struct kernfs_open_file *of,
+				      size_t count, loff_t pos)
 {
-	const struct bin_attribute *battr = of->kn->priv;
-	struct kobject *kobj = sysfs_file_kobj(of->kn);
 	loff_t size = file_inode(of->file)->i_size;
 
-	if (!count)
-		return 0;
-
 	if (size) {
 		if (pos >= size)
 			return 0;
 		if (pos + count > size)
 			count = size - pos;
 	}
+	return count;
+}
+
+static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
+				 size_t count, loff_t pos)
+{
+	const struct bin_attribute *battr = of->kn->priv;
+	struct kobject *kobj = sysfs_file_kobj(of->kn);
+
+	count = sysfs_kf_bin_read_count(of, count, pos);
+	if (!count)
+		return 0;
 
 	if (!battr->read)
 		return -EIO;
@@ -102,6 +110,20 @@ static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
 	return battr->read(of->file, kobj, battr, buf, pos, count);
 }
 
+/* kernfs read callback for private bin sysfs files */
+static ssize_t sysfs_kf_priv_bin_read(struct kernfs_open_file *of, char *buf,
+				      size_t count, loff_t pos)
+{
+	struct kobject *kobj = sysfs_file_kobj(of->kn);
+
+	count = sysfs_kf_bin_read_count(of, count, pos);
+	if (!count)
+		return 0;
+
+	return kobj->ktype->priv_bin_ops->read(kobj, of->kn->priv, buf, pos,
+					       count);
+}
+
 /* kernfs read callback for regular sysfs files with pre-alloc */
 static ssize_t sysfs_kf_read(struct kernfs_open_file *of, char *buf,
 			     size_t count, loff_t pos)
@@ -289,6 +311,10 @@ static const struct kernfs_ops sysfs_bin_kfops_mmap = {
 	.llseek		= sysfs_kf_bin_llseek,
 };
 
+static const struct kernfs_ops sysfs_priv_bin_kfops_ro = {
+	.read		= sysfs_kf_priv_bin_read,
+};
+
 int sysfs_add_file_mode_ns(struct kernfs_node *parent,
 		const struct attribute *attr, umode_t mode, kuid_t uid,
 		kgid_t gid, const struct ns_common *ns)
@@ -629,6 +655,73 @@ void sysfs_remove_bin_file(struct kobject *kobj,
 }
 EXPORT_SYMBOL_GPL(sysfs_remove_bin_file);
 
+static bool sysfs_is_priv_bin_file(struct kernfs_node *kn)
+{
+	return kernfs_type(kn) == KERNFS_FILE &&
+	       kn->attr.ops == &sysfs_priv_bin_kfops_ro;
+}
+
+/**
+ * sysfs_create_priv_bin_file - create a private binary file for an object
+ * @kobj: object we are creating for
+ * @name: name of the file
+ * @mode: mode of the file, of which only the read bits are used
+ * @size: size of the file, 0 if it is not known; reads are not bounded then
+ * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
+ *
+ * Return: 0 on success, a negative error code otherwise.
+ */
+int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
+			       umode_t mode, size_t size, void *priv)
+{
+	struct lock_class_key *key;
+	struct kernfs_node *kn;
+	kuid_t uid;
+	kgid_t gid;
+
+	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
+		    !kobj->ktype->priv_bin_ops))
+		return -EINVAL;
+
+	key = (struct lock_class_key *)&kobj->ktype->priv_bin_ops->key;
+	kobject_get_ownership(kobj, &uid, &gid);
+	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
+				  &sysfs_priv_bin_kfops_ro, priv, NULL, key);
+	if (IS_ERR(kn)) {
+		if (PTR_ERR(kn) == -EEXIST)
+			sysfs_warn_dup(kobj->sd, name);
+		return PTR_ERR(kn);
+	}
+	return 0;
+}
+
+/**
+ * sysfs_remove_priv_bin_file - remove a private binary file of an object
+ * @kobj: object
+ * @name: name of the file
+ * @priv: what the file was created with
+ *
+ * Nothing is removed if @name is not the private binary file that was created
+ * with @priv, so this can be called for a file that could not be created.
+ * The caller must not create a file of that name at the same time.
+ */
+void sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+				const void *priv)
+{
+	struct kernfs_node *kn;
+
+	if (WARN_ON(!kobj || !kobj->sd))
+		return;
+
+	kn = kernfs_find_and_get(kobj->sd, name);
+	if (!kn)
+		return;
+
+	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv)
+		kernfs_remove(kn);
+	kernfs_put(kn);
+}
+
 static int internal_change_owner(struct kernfs_node *kn, kuid_t kuid,
 				 kgid_t kgid)
 {
diff --git a/include/linux/kobject.h b/include/linux/kobject.h
index 8a1332030..a0e0976fa 100644
--- a/include/linux/kobject.h
+++ b/include/linux/kobject.h
@@ -116,6 +116,7 @@ char *kobject_get_path(const struct kobject *kobj, gfp_t flag);
 struct kobj_type {
 	void (*release)(struct kobject *kobj) __must_init;
 	const struct sysfs_ops *sysfs_ops;
+	const struct sysfs_priv_bin_ops *priv_bin_ops;
 	const struct attribute_group **default_groups;
 	const struct kobj_ns_type_operations *(*child_ns_type)(const struct kobject *kobj);
 	const struct ns_common *(*namespace)(const struct kobject *kobj);
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b20ef1c95..cd5e8063f 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -345,6 +345,25 @@ struct bin_attribute {
  */
 #define sysfs_bin_attr_init(bin_attr) sysfs_attr_init(&(bin_attr)->attr)
 
+/**
+ * struct sysfs_priv_bin_ops - operations of an object's private binary files
+ * @read: read from the file that was created with @priv; called like
+ *	  &bin_attribute.read, without the file and with @priv in place of
+ *	  the attribute
+ * @key: lockdep class of the files, so that it is not shared between users
+ *
+ * A private binary file is a read-only binary file that is described by a
+ * private pointer of its owner instead of a &struct bin_attribute. This is
+ * for objects with so many files that an attribute for each of them is a
+ * burden. All such files of an object are served by its
+ * &kobj_type.priv_bin_ops.
+ */
+struct sysfs_priv_bin_ops {
+	ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
+			loff_t off, size_t count);
+	struct lock_class_key key;
+};
+
 /* macros to create static binary attributes easier */
 #define __BIN_ATTR(_name, _mode, _read, _write, _size) {		\
 	.attr = { .name = __stringify(_name), .mode = _mode },		\
@@ -438,6 +457,12 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
+int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
+					    const char *name, umode_t mode,
+					    size_t size, void *priv);
+void sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+				const void *priv);
+
 int __must_check sysfs_create_link(struct kobject *kobj, struct kobject *target,
 				   const char *name);
 int __must_check sysfs_create_link_nowarn(struct kobject *kobj,
@@ -603,6 +628,19 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
+static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
+					     const char *name, umode_t mode,
+					     size_t size, void *priv)
+{
+	return 0;
+}
+
+static inline void sysfs_remove_priv_bin_file(struct kobject *kobj,
+					      const char *name,
+					      const void *priv)
+{
+}
+
 static inline int sysfs_create_link(struct kobject *kobj,
 				    struct kobject *target, const char *name)
 {
-- 
2.47.3

