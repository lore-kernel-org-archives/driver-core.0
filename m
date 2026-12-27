Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383276;
	b=Dlo1I/W0ygRh8G56n85lCtUDf8Pv1+agaCfHKVwtVhuLXyzuy109vbhN/Hcxt4aeMaxo
	 LnfptrhTiPZyFZHAUJOAQxfJ/QiPlgIUOz081UXN1EXH12xiazULI1n24Vw5VIXOoNVZ0
	 ZJ+cNFJ85jHE+XIkmAScXS6ogxXvX6Mrup1d7AXo2gHWb0so8TWErfI74mGKxfTL4ar0p
	 8r60K32dnF2AYrj0iCCYJ949qoek4Pu39u7MxVPUV3GdDq1Vsro34ZgIlqD1ckbROBEEO
	 HYGxPm9Jypl2M9dNTTxFPetiCktYKydMWX3jAVV98+iuEMGFrTP3fxMc84BrNpUndyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
	b=mbco9ALCcihToQQRWMsITgTIQ6UbYAauJFUwDt6yGgV+e9NZ6YmsPH4PwbiMzluyR7Cj
	 mt3BpUubh5pWo/5iIbeZujdW2Y4G1Fq2O4Q+lFoMpSGC1q3xfuhVEhof17u7hW54ZlPKA
	 VmdhaFYh3JxElh4TpQzYwICjgAeoB3TtEK92dlB6DiSBhuGR6Me9h3aVaQqFwPNqmEKtD
	 KKVff2jOTrURg/L3DeArff4Q4FNqKqQyv8NDL5Up6HZTMTSgbD8ep8rDFeinueDhaIT5T
	 iC09fppQn/SLQzuULolP1bPP8J7j9jPzilcc0OFIpe1PewCTWJJ3oW1bnpxmoVPtDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlcymdxc;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D6B606A6A9
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 14:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D6B606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlcymdxc
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c9138f7edso595958185a.1
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 06:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383275; x=1798988075; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=nlcymdxcgd7YM4P4fL8Dz9uZPDAlCKfXe18XYWNRRyifI2uS3GK2PMJN40JhGAQZDE
         kyPBVkyz6kVdalm+sW33maVcxktpEd5wVWOQtKUMiedzm5N7mn+7NJWT90ZwKhel2WB8
         W6GjlXk5BHt2j3J0e5dh7q6nBe//B2Urnf5IBwqOKEu07SDka5Rkj6KVNaHsaFmjpsyY
         j9elmNxnAENUQaWvR+ers0CxYQq0MpMcH8kD2TbefiBNn6w4db0mUSU+9dqRrnE/2nwT
         IXjWRg7iZUBIJFdzGR1x3q/L++Psio8O7Y5ZLBY1894U/G62/b78iWdqz2CSx1IHHkr9
         TBsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383275; x=1798988075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=YQf21T8AofLE1ZwIkebZ+UCwbBXXqVzi8wyCzGc8btPv755udBtS7Wb7xHyQToDKsd
         QHAfKhU771JgbW0QZ+SIRorARVDVB/D8qVoh4Jd8UHc2ZcYNavFFdU3DIBar20/CLSp6
         +L9JZdRyEjjwe3Zxf7af/fVFQBlw6Rb0JPqK4mjFaAVmdUd8kVU1eh/SCZu43X4c3E2Y
         HOXE8nDgpWVFKVlecgQ5sxgCBftNZiL/UC02OQFfQTiTl9+CPiuBNTrL5Z1/IE03EOSD
         Hsf4p37zYAHSpSbHvsBNFPQ1QCFwX5KNPvtCQzKb74PA9IbRNJgFCfGtr9dQqJPpjgtQ
         TsdA==
X-Forwarded-Encrypted: i=1; AL+hErGvhSy+p0fIs9Wf7rTi46gHLn5L3bwMo4W6JozJsGLbGWHhjvFfk577Fk0DIQmy17ic8lavUkcnxR2wCw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxpslTt2SVi19K6PUZhonNrPoKq7OExsjv+9DWYZL3PW8TwtMs
	5QreLGpjru39j+QP/dO9+Ceizqn1KzcoekGwqD/cjvjos+QhDWgz3K8w
X-Gm-Gg: AZFdTZduvkWlexHkVikm/Twkuw6nv7pNGr038Pm43RgHEFY/1V0j06j3Oth2UI45g+A
	eBy1SQHeVWBt2CM4q4qCAD6GnKzDdus0xuD0FwyssfTOkvgqS1TPwLFHgZb8blZqBXg2EwG1oDa
	MKcRFa9/GeJH/JUfS3q2Lp5HEc7+ewV4BBkdQszCHQ52oetagrdPQSlWyp/RMKEnGN7kje7cvro
	YWD14g2nzJDcpnYmYI9xqkVjsa15V8mqiWcZoNDTLjPRfYwWWKK25KnMLIQwk6sEKqRkvb8369T
	RfRklwD2Cu27scHq+aDmrCkOLumEP97ihOI/Z2UEy6o/FA04Q5A70YQwNn/LQhibjLek+wEHSqP
	q3+HlZeCnNS/KpefeCd22JVakHQ69zwg55JPY8WsiLVTnCqNuwjU1y0IdDdh++x1JYwK94vfS4m
	pZygjLTaaI93ePko9MtrGSC9Ig8IdUJh+ZCtlB6LuTTeE4XZVgOfT0oBJzHneeMADe2AfG00iyf
	crSrNaVZeLXVUVPcL9Qwo/RTOAIag1wj7nCDU1Po3EI7wdRNzB/+uCWJXwDX90yfAs7hw90e6lJ
	IKvCZuk5oFJ2McBtyr2Y8r/gyLOgZ0iU9N02ijRfUHFqkEua7RebkpER+PpeumgPkik8CV9MIiy
	YVQIg7IsX97VVUginA3PmvbwvJRQbAeWeHP3X9uv/TRl3R6FClQDrBP3bLocaWHqc3diLbyIA
X-Received: by 2002:a05:620a:448f:b0:949:70ec:7e76 with SMTP id af79cd13be357-9562784233fmr2902112985a.1.1798383275148;
        Sun, 27 Dec 2026 06:54:35 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:34 -0800 (PST)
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
Subject: [RFC PATCH 4/4] sysfs: remove the non-lazy private binary files
Date: Sun, 27 Dec 2026 09:54:29 -0500
Message-ID: <20261227145429.71634-5-zhangfeionline@gmail.com>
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

sysfs_create_priv_bin_file() and sysfs_remove_priv_bin_file() have no
users left: the devicetree was the only one, and creates the files of
its properties lazily now.

Remove them. All private binary files are lazy files from here on, and
kobj_type.priv_bin_ops->lookup() and ->populate() are not optional any
more.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/dir.c        |  3 +-
 fs/sysfs/file.c       | 66 -------------------------------------------
 include/linux/sysfs.h | 34 ++++------------------
 3 files changed, 7 insertions(+), 96 deletions(-)

diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
index f8a5e0eee..62ee7646f 100644
--- a/fs/sysfs/dir.c
+++ b/fs/sysfs/dir.c
@@ -65,8 +65,7 @@ int sysfs_create_dir_ns(struct kobject *kobj, const struct ns_common *ns)
 	}
 
 	kobj->sd = kn;
-	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
-	    kobj->ktype->priv_bin_ops->lookup)
+	if (kobj->ktype && kobj->ktype->priv_bin_ops)
 		kernfs_enable_lazy_dir(kn);
 	return 0;
 }
diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 634893489..c858c032e 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -662,72 +662,6 @@ static bool sysfs_is_priv_bin_file(struct kernfs_node *kn)
 	       kn->attr.ops == &sysfs_priv_bin_kfops_ro;
 }
 
-/**
- * sysfs_create_priv_bin_file - create a private binary file for an object
- * @kobj: object we are creating for
- * @name: name of the file
- * @mode: mode of the file, of which only the read bits are used
- * @size: size of the file, 0 if it is not known; reads are not bounded then
- * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
- *
- * Return: 0 on success, a negative error code otherwise.
- */
-int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
-			       umode_t mode, size_t size, void *priv)
-{
-	static struct lock_class_key key;
-	struct kernfs_node *kn;
-	kuid_t uid;
-	kgid_t gid;
-
-	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
-		    !kobj->ktype->priv_bin_ops))
-		return -EINVAL;
-
-	kobject_get_ownership(kobj, &uid, &gid);
-	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
-				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
-	if (IS_ERR(kn)) {
-		if (PTR_ERR(kn) == -EEXIST)
-			sysfs_warn_dup(kobj->sd, name);
-		return PTR_ERR(kn);
-	}
-	return 0;
-}
-
-/**
- * sysfs_remove_priv_bin_file - remove a private binary file of an object
- * @kobj: object
- * @name: name of the file
- * @priv: what the file was created with
- *
- * Nothing is removed if @name is not the private binary file that was created
- * with @priv. The caller must not create a file of that name at the same time.
- *
- * Return: 0 if the file was removed, -ENOENT if @kobj has nothing called
- * @name, -EEXIST if @name is something else.
- */
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv)
-{
-	struct kernfs_node *kn;
-	int ret = -EEXIST;
-
-	if (WARN_ON(!kobj || !kobj->sd))
-		return -EINVAL;
-
-	kn = kernfs_find_and_get(kobj->sd, name);
-	if (!kn)
-		return -ENOENT;
-
-	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv) {
-		kernfs_remove(kn);
-		ret = 0;
-	}
-	kernfs_put(kn);
-	return ret;
-}
-
 /* serializes the creation of lazy files with sysfs_update_priv_bin_file() */
 static DEFINE_MUTEX(sysfs_lazy_mutex);
 
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b7a495a85..c86696d1a 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -356,16 +356,13 @@ struct bin_attribute {
  * burden. All such files of an object are served by its
  * &kobj_type.priv_bin_ops.
  *
- * With @lookup, the object also has lazy files: private binary files that are
- * created only once they are used. They take no memory until then, and stay
- * from then on.
+ * The files are lazy: they are created only once they are used. They take no
+ * memory until then, and stay from then on.
  *
- * @lookup: optional; @name is looked up in the directory of the object and is
- *	    not there: call sysfs_create_lazy_priv_bin_file() if it is a lazy
- *	    file
- * @populate: needed with @lookup; the directory of the object is about to be
- *	      listed: call sysfs_create_lazy_priv_bin_file() for all the lazy
- *	      files
+ * @lookup: @name is looked up in the directory of the object and is not
+ *	    there: call sysfs_create_lazy_priv_bin_file() if it is a lazy file
+ * @populate: the directory of the object is about to be listed: call
+ *	      sysfs_create_lazy_priv_bin_file() for all the lazy files
  *
  * Both return 0, or the error of sysfs_create_lazy_priv_bin_file(), which
  * fails the lookup or the listing.
@@ -474,11 +471,6 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
-int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
-					    const char *name, umode_t mode,
-					    size_t size, void *priv);
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv);
 int sysfs_create_lazy_priv_bin_file(struct kobject *kobj, const char *name,
 				    umode_t mode, size_t size, void *priv);
 void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name);
@@ -648,20 +640,6 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
-static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
-					     const char *name, umode_t mode,
-					     size_t size, void *priv)
-{
-	return 0;
-}
-
-static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
-					     const char *name,
-					     const void *priv)
-{
-	return 0;
-}
-
 static inline int sysfs_create_lazy_priv_bin_file(struct kobject *kobj,
 						  const char *name,
 						  umode_t mode, size_t size,
-- 
2.47.3

