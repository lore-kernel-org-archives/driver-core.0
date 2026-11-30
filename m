Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010508;
	b=D1KXMD7Ww83Z4a7g2lPrE5G00iOoldo8aAn6FShj+diuEzUgg3tMRATPzHnamR5AA5bb
	 DV4pFYxvaaPIUlKXEACxKqSsp6c4Cpe0H7IGD62NnVg8MVULtQijCB9JepPkVw+hllxaw
	 L3zIfIlWOhKH97mXRAPk52/mINz4VBwsZJedN59TNjFqBE/Jhh+iF0RO/WBxo+mMD3uKb
	 3lLvpSuFOHd03JvnIvEz/GbnRewUGgLBG1HKVf7oG/AqVPluNoriLTrOfmFeBhiphJv7B
	 Y90rH47s0QGJbIzm3n4DleMJWaRvjHgJKw9KY5wyXz6Na0o7GPi49becmApRTU/V0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
	b=Xdj1U55Z7vw9ksdKPgnG7CZgxk+xpSz6eGgRO3k4d2OdpH6/Ig2CABtxtlN5SPqQWy2f
	 riU682SHgbFLjkUNWVXKSSujKusbmIKZmM1x4KTZDJFBDjyEzh0jplpjFSczaPRu2jrvU
	 u1sn1cK9iRz73xHTk3xxk8SFeORfk4LOQ/fA39M10BmTMRspyb8vMW0Q1X9iLyJF0kOid
	 Plfa4SJHV3d08k5MZXLcni0E29HT1bp+d7SkkMWwkUcWLFCoE8EiQAqoS0UCPeC6jPl8g
	 lS6ut5feAr/Z6WoM6EY1nSUy999SaGaOi2iM0m9sRflg3zLO63mVYYmrSda1PL51BnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FLTIz7ML;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF490606A6A9
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 03:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF490606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FLTIz7ML
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c58f18765so7546444d50.1
        for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 19:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796010507; x=1796615307; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=FLTIz7MLFRzPgH7aAglx2lz+hdtdamGmVWeCWwFevF/Kr6GkzRiKh5xms6m/CdAnLK
         +hRTNxjQDYMnkmUUzbLGmVwY5Hw7L/cpjQAeoHY2A3uPa1eQx0L9kW4ltgfHzDWJxulR
         wZxJCc4ZsmavEKT0nMGPe7U/L92yfHpwhP3qI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010507; x=1796615307;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9GWdxdVxdIGkOxY5Tbk+lgGjO8eD0VHZafT5hWdJY8=;
        b=gaWxzHsmPhyOxd5zTWQiRJP/xLbdxIslq3Hc5PLsH2TsK3uYxLOvw+Twm7wf1OqLzW
         XxAwzqmSJLxcpHaWLx86oags2kPLrrk1n48VbdVTretEtEf6+5PKrCTUp/tk/thdFFHw
         rog0nBaUTI41TsDkTRCQF+E4UNfU3/bfCk0vpi4xQ/ah5/sYZUZ5hx+WyjNA9SLQnBAD
         LBimRzoN0Q5c83zTacFzxVNOJEpAaS8kKRbGwE3mxLk3SxXBMv20z1YfUVkpzHV6ysHm
         etkXayLXSedIBNSx+o2PwNBhYxkwzGpnqF7++jTWwA0oahXm+sa3bHIBVC/y5UYn2ldK
         oRKA==
X-Forwarded-Encrypted: i=1; AL+hErH3jhfVPCHhMLQnv6/fcybkFUncu1pHf76dUkQMQlF8iGH/S/MxeoKZQ5/N8Mbzp5bjGMFEzMHvOJwXiA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+BJqFFSm91p6TgVzHjY6AX0GN1P6J0/csfiFOfEyuVhBfBcWzz
	DZqaYZJFibJeISnAnbNJ62T2TRPkBW0hickj7r9AOPuvvGV8PcuIFfqWtVRQRnGp9DY=
X-Gm-Gg: AZFdTZeQ6iMacjDpZu6p48xnt8qa8q33HhbvtpTD9Vo63rfwZKRKBdvViyiTOp5Iv89
	7D8AQbHBaSbrXRlzZ+wpfzNK2LQfqSJ7SdoFiUldqj7vWuYSqYqYFO+9yN9asGj/aphD9ZD391e
	Q0gIfduO3nCm2ZWxcya8VH3rya5Ns7E3zaACsyW0KbcJtDd0IoPbc0ChxGEVVby4gkMtGvuzdTf
	aA73Y1bF0jfzo/6L3vXkTnA9HlBs9LlCAgrafcop6youa5V33tHQL8jiacqrCdOqGQ6uigxxXwR
	7a5Bpo7+J14AkFKsXbIzQjr2471q03Zpf8aXL6evK9N7kCicofLaMhnQ+unJ2ViILRF7oKjeBu5
	51hkE5dAIh1zk5VZYATB3Tj+67gi8ULkJyS9Sy3IYJB3UF7g4Ys/w/Q1FelltR7hu0zZx0uvYQR
	hE12i6R7h8+Trpq7tYjL3aJZA5pV0Y8VCc5OovGWX8ZgCtPtTxD16CxTy8/i6RywB8omiCbbM8t
	tLgZeHx94+jOVq9dfSnNrIPuF7tFS7DG17KDvIfxcg7C4ihfeo5TRX0OtolibgCAYCEn+r7QOnk
	a/oougbs+e3d0XpeQTJBGyNLWIp9nGo3uiPgJMlPCTAKHdT8De2nAGgePVuFAubyJBlBpKPQsv5
	yZkFT/7n2+wbN8mxL08qM5QFKQqOByj+8su+/neLX+bSw49LpcX1kpIUjdyy0wotd7kg2t/B6t9
	dK7SL/yU7kpacFKQ/sTvoP36+CBD+pyYVEs1Lpm7egs2ZCyDXIpBEfnACNs/ImtjhpWKhsEJEwx
	PFecBE48JTNo4b5yG9JDXQ=
X-Received: by 2002:a05:690e:134e:b0:67c:f0d:82d0 with SMTP id 956f58d0204a3-67df42c46c4mr12019104d50.11.1796010507100;
        Sun, 29 Nov 2026 19:48:27 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330d552sm14535974d50.5.2026.11.29.19.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:25 -0800 (PST)
Date: Sun, 29 Nov 2026 19:48:23 -0800
Message-ID: <2cda204956868bd5e655b10feeddf473c0034be0.1796009856.git.chris@chrisdown.name>
In-Reply-To: <cover.1796009856.git.chris@chrisdown.name>
References: <cover.1796009856.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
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

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with "..." followed by the end of the path in buf.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

(Also since we're here, let's make the comment BPF style to avoid the
wrath of Sashiko.)

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..0d9c93d68325 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -250,8 +250,10 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 		goto show_order;
 	}
 
-	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	/*
+	 * If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds "..." followed by as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

