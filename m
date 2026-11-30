Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053225;
	b=mS8UNL9OHlpHbpQXLu1eK+ecQBwbipKM7U4LUuiRIKdj+XB1L9MgnwzUzwoZeap5HpWn
	 MSVZQ4g+Ru84j7SulkOdA5DjEscbqXGhI7ziJt/5nRT5YF4GlyWBPZAvGYkQvcKw7dDE6
	 9+tS2y48gwu57cZlzldZJmd6eEo/zRzSm3vCfzOx2i0vuT8pKDTW4xoLr2sOdgxgYBzSO
	 yVgJKth7qJX3yHZVa6Na+7+eb0qm6XUnmNWbk8Pex3FT9oz9fIs7X8k8QoZLn9EnDXNJg
	 KIUjyLMlbnFffT+pMlbemWseIAoPtZxvfcPvyFwuXRystaFfJSAF+3p7rdSHMuc6r1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
	b=CLStruxQ5YFFTaTVV76A+brs7yyXRsEQ1iLcQHh4R4gDX6ymm6REx2gzNfzpsIF2PQQX
	 VpmENZf0ABJ4LR8ztv3Fw/f8Ru9oOQhWiGREkGLAPgcgRRPkA2IaDgQHy3OBtyOq2FVIU
	 YJb6d/KO5ssZ5HKqbI3s/GyJkMYZeiALcAMf7KAoAXx5rtLHokmf70EXHzmbbQSGmrXlb
	 NWvmYXxMjPf4HkEz1M4AKJZu4u0Z+MGs8j/yvJb1LpPL/3rKjwvNwFeyegvH/g/5mNXlP
	 pGMjgIZNps8dKM3Hyg0E01JhJZdu6jVRe6wADx3tkw1TDdj2IoPcZ1Epgtai02HBtag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GEDUXpIx;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53203606A31C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 15:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53203606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GEDUXpIx
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db23d8892so11212288d50.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 07:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796053223; x=1796658023; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=GEDUXpIxX7du53GekXzvIrTVsZbI4jKDQ5BPuZMtXwafaKL6WBwLmE5FoKVl4Mn8cg
         FypaKAkDrppNPNMxaYigFsb8U21aqQkEQUTPjJ92fVOoKi3pTDQj5spM9Fbvy3w/jEN8
         7d2FkF6cFEA4JZlqZ9KhgFLNKxcrSNVGV3YTE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053223; x=1796658023;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLILBBmpJ+iSWzrw4k8I6icaDh8AHrsWcShbzfHM+2k=;
        b=HMSOsN2xDB8kX5Dm08Rx6KYcsxdB7UfQfNqCDXNVXPBz9rGtnS1o16Koht7JbMkDhn
         vB7wyd/ws1+yeMbV0B071sdv/UBNth/w5RkPyAJNq5GxExfWw7lVIrcZnL5XREz2AH0V
         gkASEhNM7ZgglxPV/hvPJzUk3NKLW9I99fzlAKx+Fc/xahdrLT9BJZDKxFDkb719AIdW
         rTz+2pA/Uk3j/YPcIPUPI5zhqkemJNUhorUvCVW8+JvaC5QfSRDeKdHFatqURhDgDPUS
         60Esv4oIFhB/CksOh0lU4+tAvy4ydgqg0L3cDIKMKbhhzsXoMskZsrViI9Ylrid0NUG+
         MP8w==
X-Forwarded-Encrypted: i=1; AL+hErEcgWVMCjGpaTP1e2PIRfEhLpGBoqyKe+pb6hfmhNoXVGQaIBV3UjP9zBXTrpQ3RyFv92GIR4tUyFm4zg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8iI231T3/rFvdt7RRmyhzYTDLxe5sclsS7VbJBAkD+3OpMbdgb
	5UqHRuPz5kMsQKO4zcxGJwHQwuWTBnXGH2sXjJ+dKJaRB5WEASaJM/BXJ3JDQLgYqo8=
X-Gm-Gg: AZFdTZezEKr91mJ2xATcluRCutptj73pRb+OKMArSADSxaWaSM5lPKkEW4zhD0VdL63
	ORfdoQtOcMeD5J0JOt6DwV3Tr985A2pL/fxdmaJ4sU4KB99R80CbFK5XQov5k3nTzd8tJ1X7a2L
	66CzM6j51mrNUNCgD/5cj4cMW7p4ojvl9/REt9nDDTusYzEB/EnTyBwlMfaAnN3qqJpfHpjfl1u
	ukXwIbm9sj/zmy+G1pgR5Vn5mhL/2eOIzmC+X6wev6PJLPl/YUT1mH/uV2Al8mrwtgIJKdiOVN3
	xmMP+j7bQ0D0DqW9enQ403NC4X2npZXhccKiUEjzNwWWhuKZmdVH2RqqNHP0bIzCuOV+8TVWT6K
	YkaV6MsI2XlKADTRwAGpKslKEKrioxlIcd+SzXXEq7kg8PKGff/N+ndUtUrMKjmiur8S6dscyIf
	I8iWS04qZWsOou6e8ijLEdG4mf7JRKX58a2eHQ1FKDs2NvdftpsrvE5LLqWzGkWoEmrOWXcvqYx
	ohT2x4LDVI9S/G53fAyW8ym/pxtOb4Gv++/DXjQ1ibfRV0Hv6FmmDOe+YbGSAT+7m0S5Txg96hY
	/ftqx7En9lSRvIdxyPvZN47PwkXahQKMhgC05+GfnCSbWa6SoPgexzdw6zutnngmaXRVnltqLVJ
	IyaMaZoE9smgPT7Hwi0NlciLv/MFrGhqeDv9wfSraO4wpOEiruBNKA1oteQy/bx1H8LFIh/QdPu
	3ihBzeOl3tmq9GOyee9Bt2HrZvKa48G1eB6dWYo5cCnmdP/r9YOFXAPoOaCq2wBg5yfBtxReQs1
	qN82GlrHbRQRKaGXnSjaHI=
X-Received: by 2002:a05:690e:4893:10b0:67d:d80e:bdd with SMTP id 956f58d0204a3-67df4439a23mr10664172d50.51.1796053223288;
        Mon, 30 Nov 2026 07:40:23 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm15404611d50.20.2026.11.30.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:40:22 -0800 (PST)
Date: Mon, 30 Nov 2026 07:40:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Serge Hallyn <serge.hallyn@ubuntu.com>, Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, driver-core@lists.linux.dev,
	cgroups@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] sched/debug: Drop the "..." suffix from truncated
	group paths
In-Reply-To: <20261130075842.GI2668804@noisy.programming.kicks-ass.net>
References: <cover.1796009856.git.chris@chrisdown.name>
	<e862fbf44f8775897fde00c76fcf111f4ab87857.1796009856.git.chris@chrisdown.name>
	<20261130075842.GI2668804@noisy.programming.kicks-ass.net>
Message-ID: <aw2Y5DfD5_AkM7Sl@chrisdown.name>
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

Hi Peter,

Peter Zijlstra writes:
>So truncated paths now look like: "...oo/bar", rather than "/foo/b..." ?

That's correct :-) Since the leaf is usually the part one cares about when
differentiating long paths, this seemed the more useful end to keep
(thanks, Tejun).

>Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>

Thanks for the review!

Chris
