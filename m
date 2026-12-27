Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383196;
	b=ZddiGnreza0kgYkb8GvBMyawFnqe8B5UWvR2KmFZXBFoqgslgoR94ZIyoreSQkGZzVZE
	 /NbHEJdkyjMF4z7pTgmewJyaC1xmK5V5rfrh/bD0JM5QN4vQ4jc5UYvAOchmxWl7RXutt
	 4qsYMofQJrhadK+Lqbb0D7yEyGF2yji0wTdqOfklBIe1y4rcLC3KCp3UR42SfrG0KYLBL
	 1xuqODBaF+EFh9WN478LBKyV78Akp7NR6M1RpuXAoid3V9B3bTl8HKli+zEoL8jv9D7HT
	 ItYLd3AIODxrghtLrVmA/IN+aRUZ70iMYmyam22Cm+FeiZjzR6dGIP/fKTg9FqH+RBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
	b=byyEntAksJ26cd8CvwveWACd+WZn5DZK2WGpN5hhbv9aGZKioFUiFZB5z/y7EhF9JHoQ
	 ns/xoKIeG1xHowdjsWIT0msUAEwgfhzE1Jww6TcVohfkhNP90uA0Dw8kNwUy7zTMK10wJ
	 azl2qRoYemip8nnQ4yBXCGGq79teU7zOMX6KXZ82+8wmbYEQ9tkoi0iottfWpX52kH/dE
	 bBZZ7TrJmsCJn0N3ye3ynCV6kVbt8NMrMQvKRFOH3yTqFauHLGC/Phcd2yncLrW9eQGQi
	 zISyrls7jlABqbL5l/45k6YUN6t63nKUNq9kQE4ug79nqy4rW5jzULHuJ9AStMQtIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ai0+/5mj";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E784606A32D
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E784606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ai0+/5mj
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5603d476bc8so52644901cf.1
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383195; x=1798987995; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
        b=Ai0+/5mjyccUn2BLjvBodkG/P2fdIVT1qk4t62CziZRiJewTCvYWBTkMY92A9sYWfy
         ehIFyukeKZI+T6bVWv93oocwBVHNrXPsH7nmyKGZsZT6r+GDBMB061EmZZXDGcUhWCTw
         9SZtHtI3zaWkE+OKmvdbJFrDAJImGNpyC9uKypZgydXy9MUKHoRk/8HRt0NsGXmYvWvY
         SHrAMd1sczEyj9cFSLjdHTii/uMDxTC81FCCrb4+GVFXDASwXAw45agsDPt25bMIFcom
         FwK/MKXFBKQwGJY6PSfRSy2LDqnf2qjCngftG/S/lzKYRGyppIyBv6t2xWReGnXyQNxU
         BgHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383195; x=1798987995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
        b=dL2Z/m4hT8oxrfpKpSFHCJqaC+k1CMWlqGxC9HAktZrZlBL6Av/vlZzksGmXATfBpu
         z5gAMXswD9OgBmcZomC2kZ98Atcyq2m1M6pkVYqdCTkEWEBgsU1ctSwmRv8OoyQwcgGt
         ElrcKbLaJJRA3dYvTHuq0V0NYeIvJsQ1nksXlGvZ7neEt5H0in7JHWS1n+5jjQgymU0v
         g9MVXnMTu61dPpAI898qte9m77fyANuitdSxr6rl3WfWudWPkPHsJtJCP/tubl0uNMgX
         vSXJSz+nPiwBG2X5wxu91GxLsV185E1smG7T/0goKd1MjMBnL8mQk8k46iB1rgPVW/Wh
         Obgg==
X-Forwarded-Encrypted: i=1; AL+hErG6eaQPPVkaXaWyVC4Fbzb+8vxvQq1UMdX3OuHpUchxSCZSlBYsVHwaygGFbw7PkDFFq9eMRyWa+NkNTQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZkQleheJbdwz5UxVUcD5+7QbXwPQiQZHmjxBw0xOpJoRszQ1C
	GhCqC5pcnnWGz9m5odooXWW3IOVXh21dKqoo0BAQ+axlsqLtsJwvmql1qEFFF6szaribzg==
X-Gm-Gg: AZFdTZeA0AMZroqk+p5OCbkxxmnx94H0626MO2J1NplB7P4tflN52b81bCuByXaiWW9
	9OGV78xXgzL8Ngba4yGk6qQSzCvbO60h3GhsUXz5h8EWZWilcOJzqD5Ma85zKIsUCeD+PNhxv53
	FsFO+K6a2qxAhB/IaGRoyQfI34XoD00xZVZw34T0tSTEKSGs59m3vOmO5aTwblvPthwca+c+mLi
	j5/BHLV9Yks4XaXTzZQWYJVFNxAQzAsxSEOSCrUK2yHi3htlOW8SZjV6zZqP8oq9Uhm0zCS3EMU
	xGa4UP2Pj0pqMus29vKD0urXCpq7jFJCrGTZDv3CTBAqX5myQkjPW7TRHXF/dU9VKc0wdHUuAe6
	Ni+wzeHJFJZrwhWiSccWd8kv3b5k6CEmhNHZ0hX3IipERwgSoZ/hOehrMQmdadK992Cmin+4k3M
	NAieIWS2xebYY+KzI/I59UAD/4/jK2grfheX3gvimVOj68IR9WB4dCM+/nuWWL/lgHz5T+DVoUO
	qko2MVcUMYt8opx5t+QMQmrgKtPmJsPPw+qE9eiprPha7TtsfeQTNx80YUB5URJ3JGy5M0ANW/U
	PhMJ3GCguUSPqVcFKHgTowSz7vkY4WRMPWduvxSIPF9MM5Mit+VtSCO1/kc+W8+QGAfZm8MgjcA
	NWUWVKbLW/5HPrE0rUqyqQjZFBLvRG8UedgRKXacoipMCwuSU8mQ=
X-Received: by 2002:a05:620a:1a0a:b0:94a:e36a:1dd1 with SMTP id af79cd13be357-9562cca4cbamr3165126085a.61.1798383195437;
        Sun, 27 Dec 2026 06:53:15 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.14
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
Subject: [PATCH 1/2] sysfs: add private binary files
Date: Sun, 27 Dec 2026 09:53:11 -0500
Message-ID: <20261227145312.71222-2-zhangfeionline@gmail.com>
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
else, for the devicetree to a child node.

The files are read-only and cannot be mapped, which is all that the
devicetree needs. Converting it saves 1488 KiB with the tree of that
phone.

A smaller struct bin_attribute was considered, but it would still
repeat for every file what the property knows. Creating the kernfs
nodes from drivers/of would go around sysfs, which nothing else does.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/file.c         | 112 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/sysfs.h   |  36 +++++++++++++
 3 files changed, 142 insertions(+), 7 deletions(-)

diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 02b98c109..6cc50b039 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -79,22 +79,30 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
 	return 0;
 }
 
-static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
-				 size_t count, loff_t pos)
+/* how much of @count can be read at @pos of a bin file with a size */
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
@@ -629,6 +655,78 @@ void sysfs_remove_bin_file(struct kobject *kobj,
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
+	static struct lock_class_key key;
+	struct kernfs_node *kn;
+	kuid_t uid;
+	kgid_t gid;
+
+	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
+		    !kobj->ktype->priv_bin_ops))
+		return -EINVAL;
+
+	kobject_get_ownership(kobj, &uid, &gid);
+	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
+				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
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
+ * with @priv. The caller must not create a file of that name at the same time.
+ *
+ * Return: 0 if the file was removed, -ENOENT if @kobj has nothing called
+ * @name, -EEXIST if @name is something else.
+ */
+int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+			       const void *priv)
+{
+	struct kernfs_node *kn;
+	int ret = -EEXIST;
+
+	if (WARN_ON(!kobj || !kobj->sd))
+		return -EINVAL;
+
+	kn = kernfs_find_and_get(kobj->sd, name);
+	if (!kn)
+		return -ENOENT;
+
+	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv) {
+		kernfs_remove(kn);
+		ret = 0;
+	}
+	kernfs_put(kn);
+	return ret;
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
index b20ef1c95..b18918cda 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -345,6 +345,22 @@ struct bin_attribute {
  */
 #define sysfs_bin_attr_init(bin_attr) sysfs_attr_init(&(bin_attr)->attr)
 
+/**
+ * struct sysfs_priv_bin_ops - operations of an object's private binary files
+ * @read: read from the file that was created with @priv; called like
+ *	  &bin_attribute.read, with the object in place of the attribute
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
+};
+
 /* macros to create static binary attributes easier */
 #define __BIN_ATTR(_name, _mode, _read, _write, _size) {		\
 	.attr = { .name = __stringify(_name), .mode = _mode },		\
@@ -438,6 +454,12 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
+int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
+					    const char *name, umode_t mode,
+					    size_t size, void *priv);
+int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+			       const void *priv);
+
 int __must_check sysfs_create_link(struct kobject *kobj, struct kobject *target,
 				   const char *name);
 int __must_check sysfs_create_link_nowarn(struct kobject *kobj,
@@ -603,6 +625,20 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
+static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
+					     const char *name, umode_t mode,
+					     size_t size, void *priv)
+{
+	return 0;
+}
+
+static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
+					     const char *name,
+					     const void *priv)
+{
+	return 0;
+}
+
 static inline int sysfs_create_link(struct kobject *kobj,
 				    struct kobject *target, const char *name)
 {
-- 
2.47.3

