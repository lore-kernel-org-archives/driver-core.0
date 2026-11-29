Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930710;
	b=Q2EB4JJ1S5O/5XpESuoaAVnASza8IWYa11+oDKNE4LSmmp3aO2YSryne/WL5x6mxbwnD
	 TS9o7gbeo2aXHF+s6p/YNJpx04VPzyXlo9jtpN5k1p8+qSs9/HbO6Bfkp2/2iz1AJc2wg
	 52NSMe7zQe6tLAYI8sL+yHztfcYqQGXfc/PP7qgeMvOHDgbPsz8kDQUq/B1p4XthxzGqj
	 SftW4kqwfrVMNhMAUr0DLMVuwvEe0qgGBqoi2r4JriGWg9LDNrHz81ZETpSL2VPqDZ7mq
	 O8ocjMKxF3yZXfkXbAmgJAnuJeKb7INOPS5DuiC9FwhxLK21LbBpHJhxAMvaTMTeUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
	b=mYoxhyDcx1mV/0xuedGUQE8eevyZ+17IcFSUaEdt+uDWEUWytBnFNeR2RhR08rrKdeEn
	 +8bStMCA42eB1pZxvqDGXRyW9aytTC/U/rGVX3zmg7aKCImaNyHQ37owknAD8wkqtiuYr
	 xJVyfMb95rmCa6NQ0672dgAz9pl9kKC/U+EeAAyXEWC+OZz2SrYH9wZnOkcO4Rpv2C9cq
	 avW4oqtADUmMKqElFT4GEO3yGKt3hHS3K79mTdmTEfQgB6Zir7yK863s5ahJs6piheaKK
	 wmSfjXE5MRajO2wF1MLvLrKWcjIZ8gNNIQpHTEjH47ow0tC/XQnMaEa4/Mbb0X2jbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KOTuxgcy;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DF4606A32D
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 05:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KOTuxgcy
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-679aeeddc6bso8980086d50.2
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 21:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930709; x=1796535509; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=KOTuxgcyYLDqEMXitIi63wCKds0VIwKkcqg/K2N4rTQYiZUqdyTA3vI6N9N+kqzz4I
         fw403+XgyeUjVEbuHQLtky48cYZgtPj7N8sHnGAxAbCPE4PPm+md3Z7UAE1T4eUZ+I4v
         ev+ecfSKSm8Za5Mirxpuzu62ahYICF0Up8CzQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930709; x=1796535509;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=zFk2xb7gPL6U3WTDPcDko4PEzLqhwlbg5sHGtZNT/OdakbO6S39+LEu0sff4+uvC7z
         vi6rTbmikieraT67/BuYchjWn1/JDmASzeHIjsWqgqEd/foLpWzhU8c/IIJfX/xMPJRz
         Ff1Y9TGekzq4ENqiW7uKW5WMmFGT1RFXaXjLqTOPHO9mMBUjZ6Gky6UA0l4v0qijp8Df
         I+0mQiUsLvokEdnUHDHBlptQP5/JWcBr65BvRdKI5+scT+XSDWQFWjWc7dW57W7twV0O
         g9GB4xMN88ad160engeXi0u5LYD/LAdAYJQoxywjgiPQPBKkreTGudcvQ11aMs6HJpjP
         qoGQ==
X-Forwarded-Encrypted: i=1; AL+hErGsv0KFX3IwhqVS/ikYzJwMEdlg0RdBtchGGLwTshZdBBned4FEAtfYMv3wxQFGfFLrqt2UsmcOgi658Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8DVmHgDt49re0+tnJSYVSxmSe/HhM7bhUU7/Cisi48VwVAjrU1
	bESABGZn7UPZz+nKztInLjERfBAlq6/x7FAkRpjut/6KM2xvI5LAzz++m0QmvVqfLug=
X-Gm-Gg: AZFdTZfZq0RnOsjvWXpVEEF6nJ9JPBX8d5D2x+d7ZArCoGOSzaHN8ItKp23VvtYACxh
	weiqqjkmXR4oX/BPtXrK2Y3Z6LZzDFdJeDmv43C2yfgY0n2IVVfh5isWDSXf5+Ut8FyNpzK8497
	3q8InsuVeshpqnmDf72uZ2vdTod5BfCr+mvM9W/hWZN7t66ay6UDfeHn/B9ovvknUoBRvr7qS/A
	d4dNpxAqQmqxWSaRtc/JnXPEuEfVgm8mWn6fEt9yhh21ewMSwINnKWqW83WcuXZnOxpb+w+smsO
	RF/qrPKw5skBiUCzm2jKd0s2YWnGIoSWUOdQQn1drwzlg7UCgLwUwccFg/G8JMv7B3UGGhou0LS
	i8Kv68FqpMwgzlYBHEKG3fRd9ng9tO0vIettuZ0MSQuNddrd81Ub9m7i07W3LydCSvAZ8muA/cp
	x81ln5sVVH45wMc4xdW4JIUqUrXdntnsJD5toGC44JOTGvgBxTUeJpEhs+ZmJiGK4aAgjTKzs9P
	fp3UVhcA27moA97rSBGUt2Gqk1oPnLB3xJwiynq54BEXcUos7N4DwFZDyzpODLV3f21UbVEBiML
	UH96JlJJgOyz3+yJaZE5p4naMgZul6aNrNAglzjlKct8YV2BeXtKRDXCq0ulzHvmzYXSRfiKoZr
	Z/s9uR65R3ng84FGhyf+o5wHI+msVP0ysbZC9oLxc7hAD/bFP9+yuWuTLwsN/SZrwdzdcsscvZR
	DDOmDO8Sy018dEqyH4S1zGX4lG1W1jlu1s/nx5RedhYaXGM93S1+91OzEdJgqeiax8O2uD503dU
	RRkZMnAvj54hVYuH0Y64Ao=
X-Received: by 2002:a05:690e:1248:b0:67d:b995:a5c3 with SMTP id 956f58d0204a3-67df44b55admr11563028d50.70.1795930708932;
        Sat, 28 Nov 2026 21:38:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13560645d50.2.2026.11.28.21.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:27 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:25 -0800
Message-ID: <0543b8377d56713b74126cb9d4916e0a19f272b5.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] sched/debug: Mark a truncated group path at the start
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

When another reader holds sched_debug_lock,
SEQ_printf_task_group_path() builds the group path in a 128 byte buffer
on the stack, and writes "..." over the end of it in case the path
filled it. Since the previous commit, cgroup_path() keeps the end of a
path, so a long path now prints as its last 124 bytes followed by "...",
which suggests the end was cut off when it was the start.

Let's have task_group_path() put the "..." at the start when
cgroup_path() returns -E2BIG, and drop the suffix.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..b5ed9eeecd49 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -935,15 +935,15 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 	if (autogroup_path(tg, path, plen))
 		return;
 
-	cgroup_path(tg->css.cgroup, path, plen);
+	/* An overlong path keeps its end, so mark the start as cut off. */
+	if (cgroup_path(tg->css.cgroup, path, plen) == -E2BIG)
+		memcpy(path, "...", 3);
 }
 
 /*
  * Only 1 SEQ_printf_task_group_path() caller can use the full length
  * group_path[] for cgroup path. Other simultaneous callers will have
- * to use a shorter stack buffer. A "..." suffix is appended at the end
- * of the stack buffer so that it will show up in case the output length
- * matches the given buffer size to indicate possible path name truncation.
+ * to use a shorter stack buffer.
  */
 #define SEQ_printf_task_group_path(m, tg, fmt...)			\
 {									\
@@ -953,9 +953,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 		spin_unlock(&sched_debug_lock);				\
 	} else {							\
 		char buf[128];						\
-		char *bufend = buf + sizeof(buf) - 3;			\
-		task_group_path(tg, buf, bufend - buf);			\
-		strcpy(bufend - 1, "...");				\
+		task_group_path(tg, buf, sizeof(buf));			\
 		SEQ_printf(m, fmt, buf);				\
 	}								\
 }
-- 
2.56.1

