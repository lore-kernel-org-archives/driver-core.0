Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010505;
	b=al+EC0PELrQCLShUa9gyYiUqSAyyL7Nvm2v2OCEw9bW4WPchIifrH+dPcw6mdQM/RC9g
	 MdJq+7V+RAUMnvjPUnInK+dWXDEPLeOD7/C4xyDXCUWFW/TiXyPOdzHLc7UYzmfheEJFa
	 A7J3YalYYZVJ0Kf889KZ2bHJts2C7vuGjcUiurA5su3PTFuJhmN5lTIO4PYJnSmFwNWjB
	 Q4y4pSD2ATR7XZBtRT10GgiJstGXOy1YJcmOWgf7S8pSHTsxznZZ7S9yf6CCPx3ixqy+E
	 NmihpbqF63ozuKCPxEiYMnBNUChvvjAts8MswbC7R7pmMUcWT++1xEvuUbL4v9lAftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
	b=14mwLpY23LiXWGnssSqxkXu3NJNcojUXti/LN5pdRR+IpG525P0s2qqvjuBG2zm7cN6+
	 vqKrQG5jkL1KlsraK9Z1IZBpkwqW/LGH04ozj87JMWVJKva7LNEHvk2WQ4E3TOXB3y0cG
	 FHMhPsPFupo6dFkwXB+s/ebmssCi/p84eZcULixs4mamBS/ikhHp/Tne3pXI1Wt5NxGGU
	 0bM9Gu0vKl1XVdcf17Ge9gPN92XyG7gxSfOgFQtcSdgnClUo0OpJ/VKAKgpfYAoTkd+fO
	 3799TpfMbsOm7iuQLCiWIySSP4tOkOASjATpEGnZyw2ubGpWHANicLbemDvmlN9sEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="f/Hd+RdW";
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E71606A33A
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 03:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E71606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f/Hd+RdW
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67921b515a7so10069033d50.2
        for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 19:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010504; x=1796615304; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=f/Hd+RdWm029O83F9uY3kHv/L42pmh4C4kq9VV7oUGPUBhGjkhpU8RMeDsI8NKR8VN
         6jMgOkYAvpNji5YUIFvCSXYxEISFxcjxQHkGLi9O9PqOZHnPM8PWaB7aFBAEG27PTgpA
         OwkX4SVW58vhUq+Mh99hn6EGcH/zVQN4o9V4o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010504; x=1796615304;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DeLi+QXt0okG28buVrGSQd+bvV3qA1PMwKWbOSMOHHU=;
        b=Ea/ZFbnen0V7Ws8kpVdYWU1VTiEZ8YpDoSj3olFqpFajRysc+xfQStgITbW/GJjoXm
         cIQUmtPGuCe8cIKV4volQoQhx87XqNZzWWXjdnmgAP/PCQvR+GLAosGGJDeQBWXGWUzN
         t7g1pTXjTWVpve+s0wO58PdqM8eD7xYfyLxyn7KB/Ito+16hjZJVU4eXzY+jwuAFgjnq
         kshqaX1eGNlhWdf4WQydsYjjZlvrqbL9ZeAXGLtARymIAxrLjvnwlf+n6hUXLib9eHcr
         uHzOMtvK/kocNlnebvbs3+MaZD731LWx98IF5DgES/BNO9WUB5c5wUQ2AaS/f6VQOyJC
         3HtA==
X-Forwarded-Encrypted: i=1; AL+hErGP9+JNXO4vrtv7CYeA2Ag2s3R68842p4BasGy1R89R3SWHBxeggQjPv8ABY0EySLcO0lOH377OC6qfWA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+tn1jH58MvKppk3nE77YAAepgzcStkNi+fkZX3S0uXVx9QXvHC
	z368ILneA0SWWOI56zON9ZUwvgbdgUzSGBNCKIIT6iagWRsBxAWNwLjGfzh1Xc2hgMg=
X-Gm-Gg: AZFdTZfe9gtJ0eV8M/JJMJmUWwGUVrsMJTmMNuOHgQK+3t7gLUm78Sgxbhdl1A4b374
	Z9TYar7CUnSspfUf+l8hp4oIXInlekIh6O2TcE9mpfg+xaqa3A5BZJfhN0YI0a+akqTQtA5fEw4
	C9OGnw7TkjQ7UiByR7eE1iouKqMIOdeZz0E0wOtIUilw8KYMLXMvhvkTEkcjUBSHVjBUbE2ZuXc
	k3lGo1FOG9PdDemOFqO4Jh6V17f0VyYHNrrCSoeX9vXEzHwL25KA0kWA3TfhntAXaV0jMVfwYTH
	mf4VNShAtigA2imTu0AxrHkw6b25WW3+ZQvAkaxI/S8vCVKLZvLpm9ATrBfANdb2qXRNhHEUf3+
	bmop7/AI3V6J82tnVockkG7nixNVRCtyoFCyt0Wgo825dTaU5CTph0co1DN0Qb+9uyO3dCiXAbG
	otFXKaDF/k33vRbVWt+DHY3jH1F6Vxjf08uIWq6nrlfAw1rR1R3ycKAnFq9ZTga4ph9TEQ7S5f3
	ouayzkc2K37+7rPe8P/pJGANvW+9O/4Np+xxOttU0c8FlpY3Uu7wIHNtwSe9IunbJ58izABbkcW
	x3umsBKBqmu6q+hbp19Drfuw6vhtVw+9kUq/3fo3due3JusYloewPX7UeSS48nXmIsn9YAjUP4W
	vh46CLQieaZU8dX2dl+UaLJyqM+SfHABCzF8lMggT5BQuaswP7bE+frhjc32dJDkQQHWJfN2/Zg
	YGscNuPeipLwwZBejYTaYxbo6SbwyImVqbwY5mX80yu1iHS1ZcP61Y2N5CJVFel6uX2CYZ1VbL1
	BptYdwey9XrR4xtB7kRai4Fudars9itKU/M74lGa36A
X-Received: by 2002:a05:690e:1512:b0:67d:e867:89c5 with SMTP id 956f58d0204a3-67df447ea91mr10534581d50.92.1796010504166;
        Sun, 29 Nov 2026 19:48:24 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33105fesm14625602d50.7.2026.11.29.19.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:23 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:20 -0800
Message-ID: <e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
 group paths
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
path which doesn't fit and puts "..." at its start, so a long path now
prints with "..." at both ends, which suggests the end was cut off when
it wasn't.

Let's drop the suffix and leave marking the truncation to cgroup_path().

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..328db4809780 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -941,9 +941,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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
@@ -953,9 +951,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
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

