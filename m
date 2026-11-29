Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930713;
	b=0ZRT1Xhwc/U/QIN5BkCKqWAFmLPSys2XLnxayhwTRxYzjAxzONmCyhZepHSWQf2o+fbg
	 F6okDXvXOTfcjZDfPH9QAYPRo8TvgeKVR/oHKrPImkbL+GrPO+YqAazmMNDaVDrzRb2kM
	 Mq9m37qmwVEmrZ55hHuWp5s/X7V/BWEDYTESvMJxwqBH9fJMBRI7OuptnZBzbds6RVks5
	 vhNHm23lz8KTvwJVyeJbxGrk9bxnOz/urst57Gut52VqmyHLcxbf4MHXpx1GhB2fLOeqk
	 FQTgxFFG3/jmWd1v5/J41tYgenmbkugrAG7PX3SkIljfSloCs49Z5BPl8Ke5fgmJkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
	b=bdz3Alz87hOlFMqCII0jJUw/eFBrGo6PX23UAwg9/Bo5zGlnVUhawG82v2sFe36B1FFt
	 IsQ9np3oiPISgSaX8BOXQhR01xkOivoH1Uhb7WeXE2fN4N3vwclRtCLae+Ux9B5daDWcd
	 AU3+GcV6FBRwOVvKssaSCBHZXW1nJmoLD+gt2Hf/nrvUwixP0nLPnqIdLHxmozIPoeuDm
	 Ah7K55B1RLLW5xNNbDg/lrTXbynU8low5mjzyDpfT/LqN9KTDRBAlyEUDVAkAdPMYfT4g
	 fI4L04Vtn+yJXA3I8QVdHeLCd1MznNGZGwFEgtP6/8THRQdm5/piFdFCTfN0yKfmxJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=D+3xfXZx;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA16E606A327
	for <driver-core@lists.linux.dev>; Sun, 29 Nov 2026 05:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA16E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=D+3xfXZx
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db6d4054eso10106863d50.1
        for <driver-core@lists.linux.dev>; Sat, 28 Nov 2026 21:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930712; x=1796535512; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=D+3xfXZxmyK9VEDxU+oA8ksFmLeyy+ZomG3TAmgoRutIIfAXWgacxbY5ifjZ88TBFI
         YmEOI/ZbnUZA1Vz2Ep88QJqFsE6m1cwMfFRladZMQ/phk8g3lfvqUPaifiQzv/fpuLTY
         7W3lwQul9Y5umtSTiIRgBYjPoHc+pKuCWYguA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930712; x=1796535512;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=AAkuQx4qzGYXaTT9f/bvCkQ65hWCMtVxYs9q3oePRKv+iurZwM8G5fvJ605gtyOdmi
         dnHiK9zOpT4M19uTbuNBePK6uSXvs4IvDqEdRIGymvEWnu7QAuqc9tqG9eh9g5RLS8Rc
         1PXVlWcwAcvlACpbLWuv3fgI25crCK0CzramYT7qHZEWvnHNkttgjegs9oOiqT8kOnYD
         pfj5zEdVVIHZz8hU54iIfawC9Q9GT5x6vVzMPlAikrLoZLXK6hQ4w/FrB8f7/xNWRtSr
         WfJoHZ6UTdhe3MPb+bmvVRQeB+4Y3e78PX1v66dEYS7Z/dIzqpgPAamvC3boRkh+Vbts
         1PPw==
X-Forwarded-Encrypted: i=1; AL+hErEVTWproYuNRaJKHcMs0WfyuXzD8i+LQKq4SKTMF3yv6gHBzp3W2oOrjUM716v7Ms/tMZKAt2CYfy7ecw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+MKBHfgTHFPAebPlMDhegWiN29PnHCTeNyhOIQyLy/LaGaJK/r
	6MWu2FWkbgFlL1Am61bu9BUqdvruc8vG6C0Hd1cNaih800oS+erXVQhRfpHmTrv1RA0=
X-Gm-Gg: AZFdTZeDtZT32Xxl9PSWjHH74qL0jbLNiimDUaewmEYfftwShGjgAz3VXLUkKu+2r1b
	7j211DBqNQcw/tQrWyXawOz7hPG9lodV7EQOYmKlTSXHAU6TvqjeONJtlRprE5osXzhPQakycds
	NGZ00pId3Q2c/3vRf24GhpLBn+MPHu8HM+ZWRS92Mce5+48zH+B9jRvTQjNpD/Lz14WcYGIqqzO
	shrIryldIMGSVRlKhnTCgObqJRWYP8K9veEOgxOW1ms4lFgj3qMDJU/scS9XjIwJhKnJtEGMcpy
	xiLEI++V67wEntzrXQy26WyKX2MiQh8qVGLytuYvLuE5rahOxy+qgIGPDslKk2MQAq+oJfLFId2
	xcU+TE/mfv+bvO5vCydPg+ytSQ5rS9gRHuIY8s+FhBMDJzU10hGmYgPxoxGztmBoAp6SxzLdN2o
	yYSm8iZNPpgSXX/mhafHjMfa3lpm4CF/5XmzE7rNtmv2zRk/9ED3ktXrstz4putMU2fWpxSU1Jz
	k0l58j1UoEuHpLsbKQ/0fpbrcimbAqG1WeuSg+w2d7W4RfjSt3Lvdg0mkor9r/ZqfCCSW9pKueK
	ua8beItCbucHQJUsPAUROF6ClfAxsyGiLcuhPRhg/8POxfT7/yf1B0ja6Z2zSb4eni5MHzszutB
	mmrOqtVlRmDGkdEr15r54oWbfGdDO/wpSPDq0wwdz69Sb9kpskxAFBu6oAd3zMTVqpa764E6NP5
	cV2CDmoa/Ci2SjB0CH83qd53vg+AqqqaVwc/Q7Mj+9HmKeOUkpwE8jAhrDVcps3T9T3kc9GduCr
	tNh2tGufRCIET7lEXCjBts=
X-Received: by 2002:a05:690c:620b:b0:8b4:c2c4:c5f4 with SMTP id 00721157ae682-8b5205537camr111111547b3.67.1795930711815;
        Sat, 28 Nov 2026 21:38:31 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52030ff10sm111104947b3.33.2026.11.28.21.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:30 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:27 -0800
Message-ID: <6058cc3be190392debbc8402ea8479528eb75599.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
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

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with the end of the path in buf, and fdinfo prints that.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..12e702e421aa 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -251,7 +251,8 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 	}
 
 	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

