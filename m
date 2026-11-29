Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930707;
	b=Kf7RHjsiO77VkvQimaIFFWofiK0UkA5809zeaBV3cVh6hVBjDyqtpQxWsaOrw7niA7TS
	 nFKlF9YOa7HvYeCgAtN2KzElPTaMddQx/E69kqVQK4o6p+rJJ+lcVAHbRfssruQk/8xsB
	 GHxdt1ANZj5vdt71fB+qg1dOFDYXIONlP/2ukk/STIF9pOoJ4dWYn0ZP+u5KlSy2xZ/xX
	 S+3zV71EyUCHx+WjPJGsIvErRXS18zwvvMUsDLXpNaQy0sjSFdR1/bwCag9S3h/Ug7SYO
	 SSgOJC9R/xDZ/gJjv5yhRhGC3jklsOcyYoVQpf4/NmP6q7RH0HIK3NABEXIZm5N8SjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
	b=EYM0FupwQyHnHc/szbNlsGfjFnqbW/MZ1ZSrXsXkZUhBzM7+gFiMR2yMSWBofH5VmLuq
	 BsrTwCWn9R5Bww7zdWxieKqjNYKd8hwxUB+Sl+hnFdMbHAYPwvxgl+iqg079wzeYrMN03
	 YNNSs94rTMF0TJoe8Vyh9qiOHqa+d3soutx2v5aE3PFVu5UimsAttHEpcNJfXfV4YjPUL
	 b+M1SoB0TOl43jfE6fOXUqbYLgK1UlEOn6KYvbSqnbiaSRtR3YS/h/2U4k2/y4MiJx+SD
	 xi5/NZZ9v7OgZiKlMYZurRcUCR7LOttyHpmH21IJLBRpw79eH2Vb3z6Du/fHKHyMl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=O3RIWKme;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE87606A32D
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 05:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=O3RIWKme
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67990a45e02so9467832d50.3
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 21:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930706; x=1796535506; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
        b=O3RIWKme+FYxZZvP5AftZTfFcr1y0Q0B8L709g3aZJU4CGHNlldbAcCkDAQ1cEJ9zx
         vY2Z2CqktPfoBAwJZ3dcFX5cn+QqugSSJGGUYoygN93EnYmF+U4mJG+wGMOP41oa9ctK
         lz7/5vxsia4/8BkOCuSwZf49AdbZHT+7HBn8g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930706; x=1796535506;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0KbF1xkxFwII8M/DALrErGWYq1KTCLz+S/am5Yepts=;
        b=QQ7kL/rf7gBr6OxEIAc/QqsRq3j0I7sISxl6D4Y6PTr5BwurjefC/Eaq3WkWBqd7xD
         k84SF3E89QUug5Ehcmc1VeHNsHaHHd5Q0/MR2lsO4sUrWBYCfeQl6Qw7fNOmBHwwk+JT
         T8qBTsNitqu0FvNCm0zfCQ7YvHzJCE8rTmR0FnOD178+13cvIrglx5ZJ71/s7I5n4CLI
         dYi0SuLxxS+dT8D0XJKROz4q1Nek8ixbz0lQm5SbveRr8a7gfJoCcG4G3/AtDxjbL9c8
         U1e+DfOKNsZqCzcmz5HemSGt0y2O+Yr5oSK54d3L1xTRDw0chbPUwTApQDvWmvoO1IU1
         jhQA==
X-Forwarded-Encrypted: i=1; AL+hErHvdGa+Qm//pT8GTATcGErtKBI8Xa8nYea1BDpodlcUUGD6ww6Fob/8MgXCylwHBDUEf7AY9F9nh05MYQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/4lIrH2ZyOBoYYHL1mesHlM2S7qxnOD1CcPAEku9Z6rSAFQTDv
	K59ZFSi6NVMuQL6BOrXzPIag7RHRYgGMFjuCyr4ew42IMHd5GMtDhRkcqZo+vF/zIos=
X-Gm-Gg: AZFdTZcWB7setC8NDL3w9ZjXqOyOgPFmZqoHn1s2gswEDLP9eSp/85hsqYML32h9Qzq
	Kus8hK901bMO36E81weP9/ZpUl4mxeD0wdYaMPjSvD+PUqZeJ9wgh/uwMGdvNw2xpCyX4isGJnp
	tx+ZgqQO6Vkf6k3BEvezu6Qb0OPHRKZsdXCmwLknIrQsq4qu/gBMikTost6KI7Uivd/LsRxnhoZ
	52+RicJJnfc87l5aLZWqzCVYO9cYDnD3A0l4AfeOOyb++QYY9MhqIY2CXIqi/SW8xNIcQ/R9M29
	Nt366/+CeEnAbSK1Go1JfRCSxcdX/REegnc985nFNPklBDKMyER/gYpJVrGObgAuUV7RQHGo54/
	erfJ9Ko0dp5erHZSui1lQVRjGrlfkQItrLeOZoVrcMgXdRb/CDJJlKqp97M8aynYolcp5tsLDQT
	BjhN0RQhiOgsSWlGne5dtwuYNZ3Jh57jFhP+DgmuV0PjsNe/C9DaQmbcTYQlky9A7kI72M7UdLi
	TQWQBQ9ySKgxtdioLp/votKbsiEAcdDu0FOxww4zw19NLwqhRYwfYuQFCO2Ai96y74rEPykYvXW
	6PTLeGRrRKg38beOl3S4Ghmp/Eky+0oPBFW3Rn3ZTvYX1/vk3Mm1fnHkj9hdQVIRvYEBYIJnLDB
	yx47WW1QvtatLCuXM1PDW6bf7UAXz+7fb6e4ou/g8uAeAU0PAVsEqmhr6NcR2rmrDl3Ppiz57Wt
	YkPbl1KcGWuPnY5u8tLAzU7r14UmAxxmc0h+0Eqk1cMV8owXY737cclU/m7PicS52vVzmjHHYSC
	Y2jhXjE/AClRqIWXL+3IjWGEVADOfho4QKFTgxwV+L9
X-Received: by 2002:a05:690e:1488:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-67df444c6camr13539916d50.64.1795930706390;
        Sat, 28 Nov 2026 21:38:26 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm12904133d50.14.2026.11.28.21.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:24 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:22 -0800
Message-ID: <585ed83ddec44c113953c0c42bcae759b3074e9b.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/3] kernfs: Build paths in linear time with respect to
 depth
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kernfs nodes only point to their parent. To build a path top-down,
kernfs_path_from_node_locked() walks back up from the leaf for each
name, so the work grows with the square of the depth. Reading
/proc/<pid>/cgroup does this with IRQs off and css_set_lock held, so a
read from a deep delegated subtree can hold up fork and exit elsewhere
on the machine, which is certainly suboptimal.

Nobody needs a hierarchy that deep, and it's up to whoever delegates a
subtree to set cgroup.max.depth on it. But cgroup.max.depth defaults to
max, so where that hasn't been done, anyone with a delegated subtree can
make one. As an example, take a 4 CPU VM where one task reads
/proc/self/cgroup in a loop from the bottom of a chain of cgroups. The
median time for a fork() and exit on another CPU is:

    depth of reader    before    after
    (no reader)        51us      52us
    64                 56us      53us
    256                363us     60us
    1024               5.0ms     93us
    2046               21.9ms    117us

The names are a single character, so at 2046 the path is just short of
PATH_MAX.

Let's fill the buffer from the end as we walk up instead, and move the
path to the front once it's complete.

This also changes what happens when the path doesn't fit: we now return
-E2BIG and leave the end of the path in the buffer. Reads of
/proc/<pid>/cgroup then fail with ENAMETOOLONG instead of getting the
first 4095 bytes, and reads of /proc/<pid>/mountinfo fail with ERANGE
once they reach a cgroup mount whose root is such a path. That's how
both behaved until commit ff6d413b0b59 ("kernfs: Convert
kernfs_path_from_node_locked() from strlcpy() to strscpy()"), which
changed these callers to check for -E2BIG but copied the names with
scnprintf(), so it was never returned. Callers which ignore the return
value, like the tracepoints, print the end of the path, which is the
more useful part.

We also now return -E2BIG for a zero length buffer instead of writing to
it, although no caller passes one.

In the same VM, the median time for a read of /proc/self/cgroup from the
bottom of the chain is:

    depth    before    after
    4        304ns     258ns
    16       549ns     396ns
    64       2.8us     1.0us
    256      69us      4.2us
    1024     2.5ms     20us
    2046     12.0ms    43us
    15000    3.3s      643us

At 15000 the path doesn't fit. Before this change it is truncated, and
after it the read fails.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/kernfs/dir.c        | 70 +++++++++++++++++++++++++++---------------
 include/linux/kernfs.h |  6 ++--
 2 files changed, 48 insertions(+), 28 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 800af10d9511..92270c9ac143 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -94,6 +94,21 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
 	return a;
 }
 
+/*
+ * Put @str in front of the path which starts at @buf + *@pos. If it doesn't
+ * all fit, keep the end of it and return false.
+ */
+static bool kernfs_path_prepend(char *buf, size_t *pos, const char *str,
+				size_t len)
+{
+	size_t copy = min(len, *pos);
+
+	*pos -= copy;
+	memcpy(buf + *pos, str + len - copy, copy);
+
+	return copy == len;
+}
+
 /**
  * kernfs_path_from_node_locked - find a pseudo-absolute path to @kn_to,
  * where kn_from is treated as root of the path.
@@ -120,9 +135,9 @@ static struct kernfs_node *kernfs_common_ancestor(struct kernfs_node *a,
  *
  * [3] when @kn_to is %NULL result will be "(null)"
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 					struct kernfs_node *kn_from,
@@ -130,9 +145,10 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 {
 	struct kernfs_node *kn, *common;
 	const char parent_str[] = "/..";
-	size_t depth_from, depth_to, len = 0;
-	ssize_t copied;
-	int i, j;
+	size_t depth_from, pos, len, i;
+
+	if (!buflen)
+		return -E2BIG;
 
 	if (!kn_to)
 		return strscpy(buf, "(null)", buflen);
@@ -147,29 +163,33 @@ static int kernfs_path_from_node_locked(struct kernfs_node *kn_to,
 	if (WARN_ON(!common))
 		return -EINVAL;
 
-	depth_to = kernfs_depth(common, kn_to);
 	depth_from = kernfs_depth(common, kn_from);
 
-	buf[0] = '\0';
-
-	for (i = 0; i < depth_from; i++) {
-		copied = strscpy(buf + len, parent_str, buflen - len);
-		if (copied < 0)
-			return copied;
-		len += copied;
-	}
+	/*
+	 * We can only walk towards the root, so fill @buf from the end and
+	 * move the path to the front once it's complete. If the path is too
+	 * long, we stop and keep the end of it.
+	 */
+	pos = buflen - 1;
+	buf[pos] = '\0';
 
-	/* Calculate how many bytes we need for the rest */
-	for (i = depth_to - 1; i >= 0; i--) {
-		const char *name;
+	for (kn = kn_to; kn != common; kn = rcu_dereference(kn->__parent)) {
+		const char *name = rcu_dereference(kn->name);
 
-		for (kn = kn_to, j = 0; j < i; j++)
-			kn = rcu_dereference(kn->__parent);
+		if (!kernfs_path_prepend(buf, &pos, name, strlen(name)) ||
+		    !kernfs_path_prepend(buf, &pos, "/", 1))
+			return -E2BIG;
+	}
 
-		name = rcu_dereference(kn->name);
-		len += scnprintf(buf + len, buflen - len, "/%s", name);
+	for (i = 0; i < depth_from; i++) {
+		if (!kernfs_path_prepend(buf, &pos, parent_str,
+					 sizeof(parent_str) - 1))
+			return -E2BIG;
 	}
 
+	len = buflen - 1 - pos;
+	memmove(buf, buf + pos, len + 1);
+
 	return len;
 }
 
@@ -217,9 +237,9 @@ int kernfs_name(struct kernfs_node *kn, char *buf, size_t buflen)
  * path (which includes '..'s) as needed to reach from @from to @to is
  * returned.
  *
- * Return: the length of the constructed path.  If the path would have been
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 int kernfs_path_from_node(struct kernfs_node *to, struct kernfs_node *from,
 			  char *buf, size_t buflen)
diff --git a/include/linux/kernfs.h b/include/linux/kernfs.h
index 73786b567ccd..056a61edfd62 100644
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -608,9 +608,9 @@ static inline void kernfs_init(void) { }
  *
  * If @kn is NULL result will be "(null)".
  *
- * Returns the length of the full path.  If the full length is equal to or
- * greater than @buflen, @buf contains the truncated path with the trailing
- * '\0'.  On error, -errno is returned.
+ * Return: the length of the constructed path.  If the path doesn't fit in
+ * @buf, -E2BIG is returned and @buf contains as much of the end of the path
+ * as fits, with the trailing '\0'.  On other errors, -errno is returned.
  */
 static inline int kernfs_path(struct kernfs_node *kn, char *buf, size_t buflen)
 {
-- 
2.56.1

