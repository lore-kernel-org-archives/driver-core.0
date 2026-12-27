Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383273;
	b=jZeuidaMTlJ2kmT8mr6S2Ynatmp0D406+vWLnMCSEqRJkG9oTv3qhygmejZlKnUrcSv6
	 8QN0Bfxg4Cn5hShlbJFhFM/je5G1GfoUQayZWCDv37riHQpMeHtEivdC9m2NsswrJgtAw
	 4zvlLkal9ZIKM8dDp47iiWkuYET/aTR9ByXHlfdklXQiJxtaeTViUbUZdYM39mFlWGd7Q
	 3h1mGheynFjUOAdnFRuvugpqNJ7vO+TNAYRh6eLztSbNZAS8utO3Em/1ZxFyUVU1zHaJk
	 O3JFN7Z9lK2TF8DVogEYZOid0+RWl3r5dK/MkY7tR+/elhaIyOnYmEM3Z4MHxkNvR6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
	b=A8oumg0HsxHqkXuQYjm4UXEv3/W8KGuiC/BiqclTujLKgrSFtjVTjcYPZMx0H8VM0N6j
	 Z2qNlIo999Pjk2P0S5LeILWzK+6481D5m0PJr/jUbRhO5xPM7FdfiLlZIDP47NeZHo0N4
	 QMcI04a9MmU1O1JhlPCXCvPcumB5/1O9o7omVAZXhTaX6YYqzT8YakciTsWo8GrE3YIbs
	 nsY9gpewEUlOy3d41lxp4JfZjQfEgcvcJQB1lsCJnBWlVupk1rlS3XP8SG+yZnGSoxQzV
	 4JTMEN0zUufqc50JKo/ujbY9kjSqK9MDDBPJOQqjEvNN9wUTAeB9bM+uPTFUN6qgc6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxsncH29;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463CA606A329
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxsncH29
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9525216ba0bso615294385a.1
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383272; x=1798988072; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
        b=nxsncH29NbsqcU26l1oTCTjlBNXAl5PVsgCIU77K6uW9rOzZ246lL/dL6aLxaHjbHa
         fT7KuYMCmDgRvqyRmoBO0C45bWtsAAhavTqlcJHCUWkyg5pdv+NG/A88u7W1QcqRzYVd
         3UN4+CWzgOhXsjLkgksvwV3eDSFFRbMEBni8zH4Oy1uNLwMJC6W14hJ0oH8Ugt3H0Y7P
         f2OnIYxmD2qZx7oeV/7cN8872ZwOOq+fzbEetBnkCdLX9rAHDfF3OsIYvilacGtG49qa
         juvV/h1BGleG4pePWtntZVYbEOaU6cXjIQXjf+upgoBcXELIMeqish5YJB/+5GGKGGyC
         uY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383272; x=1798988072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
        b=oFTKmVINdbIn2hUIU/Ph0nCpfDMPGhyilgzcvvUQCdYTHpsuGpJ4fTxGs0L6JUrxdr
         ObnUd6ENkG+XUcgbOeb+f+FfnNHzQc78+xjm3/j7KlLS+DVdX3UqyUUc2RQLUACxgGzk
         3jlgKYkqMp9WtJR16LOMVQ3V6wLXnLrUW/4ZiczpMiMIqKHy5Asvie5xNoIblJG3/Ckg
         hdO355EyDWfGm0fsOfWD6XOaeLnu51sQxGpy2oijCWnPdGf48xI6lTMGyxqXhCaYaB5M
         3+toS+lNqgKMckb3XpENgocX0fR3KfWoMmxl6DvTlQABfsghzJOGD86wNpdqx3Q4vWqG
         yzCg==
X-Forwarded-Encrypted: i=1; AL+hErE7Vx4AyKZk0cFxKpLcm45ObaAamc1dnPX1DGbV7/UOuLfTD3Q0BFk1IvyjswbJR0Nrmk/ca/oeuhsDTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCvANeWtad7AkwotBGSCClBK2V5hPmJxpi8Nsa/eViIAyZ+uix
	gfIetkn7uM3BEIVBvOJG5qprRtQl4xFhRom0NnR6orCstA4bXo7VekVl
X-Gm-Gg: AZFdTZd4KUEAw9hz061IsKmtYxvB6W8Gbc5gOqMmTvrMG3+FNbbXQ81knTRwZ22vspZ
	9JK3QEuKmiOiqlSWLpQGtJzOz9Q36+wxvhAV3PO8ZRT9JO9rqKt64CqdqGhi48PXBeK/FAblIMJ
	2OdE1QYPj9hIxvMshcVi+pXHmNQpn9K2Rp5bMFQ2bXF/9NI2eARu2j8PvHssBdTCNKbRXbwLTJO
	g9rtxwAjANPharxNOPGGXj0SDev2OiO3ZnrMdh7SK5sF6gP/67EDoBhb/hH5/H/7jIsu874ZGuf
	XWYEP1+aw5u9OMBESpADTz565Vc1rhqqbrocwLDVr6stB5SJMgXA0bHeEGpGgEg/xuP35922DFH
	Z1KZrjd7P45KptGnsk7gQoQszXHbow5Ey3jlLGcs9e5xaOkHwtSsXheSbyuEOijfs2wn9OjwQBP
	eap3M+meb82UW4gQUAgU+bmh1n9Yg+8DFtPnr02Cl+ZOcjW3Ut8r3x160h0CTYF012ySs527Or2
	uvCqdH/t21DfQAUtOkrdpal5teMEsdwMSIb5MGPsyN9E3TYirA2GYrQK3nDlwvijTq8UQLALDz3
	RQWD9aadF7n20fU0LMggVWbR301xKUp6D82xPA7f9/DmfejqhxoGqEDuYwEOVTv/BpP+vvcd2Jg
	hsftmMu/Qapw7LYgxzdkhU1vGuUyM8Lt620sgDOi9f8yLNvu9vEKCGcXUtnLIUs0dArUEAeUA
X-Received: by 2002:a05:620a:4495:b0:94c:978e:6771 with SMTP id af79cd13be357-955a2ef33f4mr3291938185a.41.1798383272258;
        Sun, 27 Dec 2026 06:54:32 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:31 -0800 (PST)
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
Subject: [RFC PATCH 1/4] kernfs: add lazy directories
Date: Sun, 27 Dec 2026 09:54:26 -0500
Message-ID: <20261227145429.71634-2-zhangfeionline@gmail.com>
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

Every file in kernfs has a kernfs_node, 136 bytes plus its name and its
slot in the IDR, from the moment it is created, used or not. Most files
in sysfs never are: after booting Debian 13 on arm64 with the
devicetree of a phone, none of the 17659 files of its properties had
been looked up, and only the directory of the root node, with 7 of
them, had been listed.

Let the owner of a directory create its files when they are needed.
kernfs_enable_lazy_dir() marks a directory. For a name that is not
found there, kernfs_iop_lookup() calls the new
kernfs_syscall_ops.lazy_lookup() and looks again. Before the directory
is listed, kernfs_fop_readdir() calls .lazy_populate(). Both create
files with the usual functions, and are called with an active reference
on the directory and without kernfs_rwsem. Files that were created
stay.

When the owner gets a file that it did not have before, it calls
kernfs_invalidate_lazy_dir(), which bumps the revision of the directory
so that the negative dentries go. For the same reason a dentry gets the
revision from before lazy_lookup() was called: a negative dentry is
stale then if the directory was invalidated during the call.
kernfs_set_rev() has no user left.

Directories without the mark see no change. KERNFS_LAZY_DIR takes the
last free bit of kernfs_node.flags.

With the property files of the devicetree made lazy through sysfs, the
tree of an SM8550 phone takes 2712 KiB less after boot.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/kernfs/dir.c             | 89 ++++++++++++++++++++++++++++++++++++-
 fs/kernfs/kernfs-internal.h |  6 ---
 include/linux/kernfs.h      | 10 +++++
 3 files changed, 98 insertions(+), 7 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 53b508b19..ebfd7e154 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1240,6 +1240,69 @@ const struct dentry_operations kernfs_dops = {
 	.d_revalidate	= kernfs_dop_revalidate,
 };
 
+/**
+ * kernfs_invalidate_lazy_dir - make the negative dentries of a directory stale
+ * @kn: the directory
+ *
+ * To be called when &kernfs_syscall_ops.lazy_lookup would create a file for a
+ * name that it has been asked for in vain before.
+ */
+void kernfs_invalidate_lazy_dir(struct kernfs_node *kn)
+{
+	struct kernfs_root *root = kernfs_root(kn);
+
+	down_write(&root->kernfs_rwsem);
+	kernfs_inc_rev(kn);
+	up_write(&root->kernfs_rwsem);
+}
+
+/**
+ * kernfs_enable_lazy_dir - make a directory a lazy one
+ * @kn: the directory
+ *
+ * From now on &kernfs_syscall_ops.lazy_lookup is asked for the names that are
+ * not found in @kn, and &kernfs_syscall_ops.lazy_populate is called before
+ * @kn is listed. Both are called with an active reference on @kn and without
+ * kernfs locks, and create the files with the usual functions. An error fails
+ * the lookup or the listing; that there is no such file is not an error.
+ */
+void kernfs_enable_lazy_dir(struct kernfs_node *kn)
+{
+	struct kernfs_root *root = kernfs_root(kn);
+
+	down_write(&root->kernfs_rwsem);
+	WRITE_ONCE(kn->flags, kn->flags | KERNFS_LAZY_DIR);
+	kernfs_inc_rev(kn);
+	up_write(&root->kernfs_rwsem);
+}
+
+static int kernfs_lazy_lookup(struct kernfs_node *parent, const char *name)
+{
+	struct kernfs_syscall_ops *scops = kernfs_root(parent)->syscall_ops;
+	int ret;
+
+	/* a directory that is being removed has no files to create */
+	if (!scops || !scops->lazy_lookup || !kernfs_get_active(parent))
+		return 0;
+
+	ret = scops->lazy_lookup(parent, name);
+	kernfs_put_active(parent);
+	return ret;
+}
+
+static int kernfs_lazy_populate(struct kernfs_node *parent)
+{
+	struct kernfs_syscall_ops *scops = kernfs_root(parent)->syscall_ops;
+	int ret;
+
+	if (!scops || !scops->lazy_populate || !kernfs_get_active(parent))
+		return 0;
+
+	ret = scops->lazy_populate(parent);
+	kernfs_put_active(parent);
+	return ret;
+}
+
 static struct dentry *kernfs_iop_lookup(struct inode *dir,
 					struct dentry *dentry,
 					unsigned int flags)
@@ -1249,6 +1312,7 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 	struct kernfs_root *root;
 	struct inode *inode = NULL, *new;
 	const struct ns_common *ns = NULL;
+	unsigned long rev;
 
 	/* allocate outside kernfs_rwsem, see kernfs_get_inode_locked() */
 	new = new_inode(dir->i_sb);
@@ -1259,6 +1323,19 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 		ns = kernfs_info(dir->i_sb)->ns;
 
 	kn = kernfs_find_ns(parent, dentry->d_name.name, ns);
+	rev = READ_ONCE(parent->dir.rev);
+	if (!kn && (parent->flags & KERNFS_LAZY_DIR)) {
+		int ret;
+
+		up_read(&root->kernfs_rwsem);
+		ret = kernfs_lazy_lookup(parent, dentry->d_name.name);
+		if (ret) {
+			iput(new);
+			return ERR_PTR(ret);
+		}
+		down_read(&root->kernfs_rwsem);
+		kn = kernfs_find_ns(parent, dentry->d_name.name, ns);
+	}
 	/* attach dentry and inode */
 	if (kn) {
 		/* Inactive nodes are invisible to the VFS so don't
@@ -1281,9 +1358,11 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 	 * The negative dentry can be created in kernfs_iop_lookup()
 	 * or transforms from positive dentry in dentry_unlink_inode()
 	 * called from vfs_rmdir().
+	 * It gets the revision from before a lazy lookup, so that it is
+	 * stale if the directory was invalidated during that.
 	 */
 	if (!IS_ERR(inode))
-		kernfs_set_rev(parent, dentry);
+		WRITE_ONCE(dentry->d_time, rev);
 	up_read(&root->kernfs_rwsem);
 	iput(new);
 
@@ -2078,6 +2157,14 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 			return -ENOMEM;
 	}
 
+	if ((READ_ONCE(parent->flags) & KERNFS_LAZY_DIR) &&
+	    ctx->pos < INT_MAX) {
+		int ret = kernfs_lazy_populate(parent);
+
+		if (ret)
+			return ret;
+	}
+
 	root = kernfs_root(parent);
 	down_read(&root->kernfs_rwsem);
 
diff --git a/fs/kernfs/kernfs-internal.h b/fs/kernfs/kernfs-internal.h
index 9bba1fc8a..03075b96b 100644
--- a/fs/kernfs/kernfs-internal.h
+++ b/fs/kernfs/kernfs-internal.h
@@ -152,12 +152,6 @@ static inline struct kernfs_node *kernfs_dentry_node(struct dentry *dentry)
 	return d_inode(dentry)->i_private;
 }
 
-static inline void kernfs_set_rev(struct kernfs_node *parent,
-				  struct dentry *dentry)
-{
-	WRITE_ONCE(dentry->d_time, READ_ONCE(parent->dir.rev));
-}
-
 static inline void kernfs_inc_rev(struct kernfs_node *parent)
 {
 	lockdep_assert_held_write(&parent->dir.root->kernfs_rwsem);
diff --git a/include/linux/kernfs.h b/include/linux/kernfs.h
index 2a7d69991..24b5b701f 100644
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -118,6 +118,7 @@ enum kernfs_node_flag {
 	KERNFS_EMPTY_DIR	= 0x1000,
 	KERNFS_HAS_RELEASE	= 0x2000,
 	KERNFS_REMOVING		= 0x4000,
+	KERNFS_LAZY_DIR		= 0x8000,
 };
 
 /* @flags for kernfs_create_root() */
@@ -253,6 +254,9 @@ struct kernfs_syscall_ops {
 		      const char *new_name);
 	int (*show_path)(struct seq_file *sf, struct kernfs_node *kn,
 			 struct kernfs_root *root);
+
+	int (*lazy_lookup)(struct kernfs_node *parent, const char *name);
+	int (*lazy_populate)(struct kernfs_node *parent);
 };
 
 struct kernfs_node *kernfs_root_to_node(struct kernfs_root *root);
@@ -459,6 +463,8 @@ struct kernfs_node *kernfs_create_link(struct kernfs_node *parent,
 void kernfs_activate(struct kernfs_node *kn);
 void kernfs_show(struct kernfs_node *kn, bool show);
 void kernfs_remove(struct kernfs_node *kn);
+void kernfs_enable_lazy_dir(struct kernfs_node *kn);
+void kernfs_invalidate_lazy_dir(struct kernfs_node *kn);
 void kernfs_break_active_protection(struct kernfs_node *kn);
 void kernfs_unbreak_active_protection(struct kernfs_node *kn);
 bool kernfs_remove_self(struct kernfs_node *kn);
@@ -563,6 +569,10 @@ static inline void kernfs_activate(struct kernfs_node *kn) { }
 
 static inline void kernfs_remove(struct kernfs_node *kn) { }
 
+static inline void kernfs_enable_lazy_dir(struct kernfs_node *kn) { }
+
+static inline void kernfs_invalidate_lazy_dir(struct kernfs_node *kn) { }
+
 static inline bool kernfs_remove_self(struct kernfs_node *kn)
 { return false; }
 
-- 
2.47.3

