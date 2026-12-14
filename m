Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275784;
	b=kb/dvpL+uZY1l0cyYh9qUTD30lTtTtB+eBNq/uElB7BfypU5xFyLeiwUnexiA3QSSUGh
	 BJ2RycwWF3/Iu/3FKwYIi+DUuER7NLE3XvzdL1eC1qXg9c+C0ZBUzw0XkD7baxscUNzf7
	 jF16a8j9nAB7E3jNDFqhS/U2B8J2NrBCujK5Tciy14Q0QAaXT+LvQmbLE5O7930MZSPhg
	 F4IBuxWVxlXqchOdyG44f2QnwQb95Rgrp4o5a9uMU1vaXjsQYg9Dgy5VJlX0CvlgqKHMU
	 6Y3/0gUg5tKw3VRVlHoABWSIW8saJ5/oSQJzAL//n6lYXyLcirj3w516FRRWAycyq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275784;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=D9r6B61QRYV5etZTZcTltwuknGXb4X3hTNjYKXNAbxDE9/migh2A2VSlEeKDwtVUdzTL
	 XaGu2yTpOLwcTeBIRjwpKXnMpy0eH1RC67SSQzUdveif/u04RdzrKbb9MIid1a/w2UM5b
	 HT77ZlPgEZXEQTtH9ZZEr/L4+kq41Pmn6l6EdKAN290VZwDo9PKosAyAqX20hyzFtBUoD
	 c8Y+n0itVwv7iM70H7VwQWLc4/zltXNbC/A2PmZR5gmz9BMzkrHkWInszTStqiAmsmx/b
	 Zv5Bc0TLl92YKy59xZhq9Qdh7/XEzbjfo4RCQ9vc2jq43r/Qc6kxhKgliH1r3mQpGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VHACrX6N;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111B8606A31D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VHACrX6N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275782;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=VHACrX6N+ZRNRB0d56At3cSOjHoSklt10S3fBRubBQgPkjxtmht1m6XxfRp2sSINkBcl2g
	L7tTMuHk+XrZyJiGb4YnA70J9+kW8JrWsm133l/5gpKPoJtOJzy0uBxwJO/RRqMkbKqc4u
	KaAXdXvRNul5etzMsJKo/igyXpJpMnA=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-RHI85RucP3q3XMx3F68PAA-1; Mon, 14 Dec 2026 19:16:21 +0000
X-MC-Unique: RHI85RucP3q3XMx3F68PAA-1
X-Mimecast-MFC-AGG-ID: RHI85RucP3q3XMx3F68PAA_1797275780
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f039529bc2so1744009e0c.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:16:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275780; x=1797880580;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=YHbcubw+L6UUwm2JngXQhrXEGmz4Avqncrj690ptO52Avhj7NFZ5J8/3idMOtJgU21
         /6Zc8qjGIDoXCksWRNyxQsC2e7ige4+unWyuLyZidcTwVuNkusbcS6m9UkeSeGD32smE
         nXSs09Qwef5lFMLEPCd1WCMgbCg72HZnG0Z0ZIGAFFe48CI28YQ1oPghxYg9pYFY2StM
         VkXeeu0w3B6UmgSafPgvWNNnT08xAV5v/HsYQRZQJaUDMz+vZ421MkeH7+uY3y+HoNEk
         rZskK2oifSeRX0tc39TTi8B4KJYI/Kwps03asXO2Zazo/++VWZ3FKqb/Eifr5et1Wa/W
         c9vg==
X-Forwarded-Encrypted: i=1; AL+hErEn3SMW+EvWqAsDt/cROEezTlbUEY0tOp2IJY89+H/plRTrR0UigPOOYgNcpuJoVxIExw7g12SFHUFrWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHIP42UF+1A4bcl+J0abXQsMzYkuDPtTtsfzj/UOpnc7IVKyjH
	QXa523Md77DUL4te9lRMK/U0u6jhZvdyZMPrSQQ8M18YufNw647eZrwIslQzXWUu9UPWn3DjiTd
	92nhokKBGKn6KfG7A5hu8ND5ndTRiwX2Sg6YtQND3KAMc1myFTtkhyPT9gfCxs2pFzCpUMuhllN
	8gmmtNfbJ1VSkSRqnMEsec/GtO/eYAxUyGeDMWZ8k=
X-Gm-Gg: AZFdTZfFC9dh2d1CeqSqUpBHBpqeFALGJtaK+zTO0dPja+sCTtZN2XDzOvK1X1dFupg
	D5wkzAJ6YoAXalqJWnisLtyP43DfScy/TenQGEBm0Tbhud4XB6be59P9LPQjLD1lASoTpOPO5ue
	3GgHxt4mRiB0Dr3InZPXm3Piu1L+bTuKOyiRCyO7T7wdKpUlybwtwRlmoTdEBHvkUrOaM=
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id 71dfb90a1353d-5f17ea207eemr3986185e0c.1.1797275780419;
        Mon, 14 Dec 2026 11:16:20 -0800 (PST)
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id
 71dfb90a1353d-5f17ea207eemr3986167e0c.1.1797275779926; Mon, 14 Dec 2026
 11:16:19 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-2-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-2-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:16:08 +0100
X-Gm-Features: Aa3M54pbuAj1v1D7WEuM3eLT-s0OqkuRoujqaXWWrrDDXzSp6wABmuPeVOnaMGg
Message-ID: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
Subject: Re: [PATCH v4 1/9] cacheinfo: Allow architectures to provide custom
 cache IDs
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _PbvQLFMIeXCAbcKO2t3aLPWTgw9_eB2tkIMDlTPXhY_1797275780
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hi Shrikanth,

Thanks for looking into this.

On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> Are you on powernv or powervm?

PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
and the run's test properties record CPU_SCALING_DRIVER=powernv-cpufreq.

>> stress-ng sem regresses 29% on this machine, starting at the build
>> whose only kernel change is CONFIG_SCHED_CACHE=y.
>>
>>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)

> What's your scale value?

The knob is left at the default, aggr_tolerance=1, so
get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
and the thread-count check (mul 1).

> With default, sd_llc_size = 4 since LLC is at SMT4 core.
> So effectively,
>         !(grp->nr_running_avg * 5 < scale * 4)
> So if the scale is 1, then almost always invalid_llc_nr == true.
> So it shouldn't aggregate.

The LLC spans more than one core on this machine, so the check
passes after all: the cache domain is a core pair, 8 CPUs.
lscpu (from the run's raw data):

  POWER9, altivec supported
  CPU(s):                160
  Thread(s) per core:    4
  Core(s) per socket:    20
  Socket(s):             2
  L2 cache:              10 MiB (20 instances)
  L3 cache:              200 MiB (20 instances)
  NUMA node(s):          2
  NUMA node0 CPU(s):     0-79
  NUMA node8 CPU(s):     80-159

and the first cache domain from lstopo --of console (trimmed; there
are 10 such domains per node, 20 in total):

  Machine (1019GB total)
    Package L#0
      NUMANode L#0 (P#0 507GB)
      L3 L#0 (10MB) + L2 L#0 (512KB)
        L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
          PU L#0 (P#0)
          PU L#1 (P#1)
          PU L#2 (P#2)
          PU L#3 (P#3)
        L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
          PU L#4 (P#4)
          PU L#5 (P#5)
          PU L#6 (P#6)
          PU L#7 (P#7)
      ...

Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
naming quirk you may find relevant for the cacheinfo work: hwloc
reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
MiB (20 instances)", so the 10 MB slice appears under both names
depending on the reporting path.
With a stress-ng sem process keeping both its threads busy,
nr_running_avg settles at 1 (the integer average with divisor 2 never
reaches 2), so:

  !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
   = !(1 * 4 * 5 < 1 * 8 * 4)
   = !(20 < 32) = false, valid

so invalid_llc_nr() lets these processes through, and the capacity
check lets them through too: with llc_bytes == 0 a zero-footprint
process compares 0 < 0. Both gates pass, and the processes stay
aggregated.

> with scale == 1, one shouldn't see all threads on 1 SMT4 core,
> while other cores are completely idle. That is expected behaviour
> irrespective of SMT value.

To be precise, the packing is node-level, not within one core: the 32
busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
empty (32.0 / 0.0 placement samples). Without CAS the same run
spreads to 21.2 / 10.8. The cost is staying confined to half the
machine with SMT4 sharing.

One more data point that may help: we ran the RSS-floor version of
these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
CAS series) through CI on both IC922s, and it does not recover the
sem loss: the patched kernel is -20..-23% vs the same backport built
without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
unpatched CAS level, while the same kernel recovers the analogous x86
case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
zero-estimate window on x86 but does not restore the spread on
Power9.

A same-boot A/B on the unpatched backport (CAS as in v7.2, before
these fixes) points at where to look: with aggr_tolerance=0, where
both gates refuse every process (scale == 0 makes invalid_llc_nr()
refuse all), the threads still stay packed, while enabled=0 spreads
them. So a CAS path steers refused processes. From reading the code,
two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
and migrate_degrades_llc() in fair.c, and the fact that the refused
branch of task_cache_work() resets grp->cpu but never
p->preferred_llc.

I saw your "Move powerpc to generic cacheinfo" series today. If I read
the cover letter right, it is the missing data layer for exactly this:
with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
"disabled on PowerPC for now" state can retire. Two things our IC922
data suggests it does not cover by itself: the zero-footprint window
(a process that never takes NUMA faults still fails the capacity check
open even with a real llc_bytes, which is what the RSS-floor patch in
Chen Yu's series addresses), and the residual steering above, which
lives on the scheduler side. One thing worth testing once both series
meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
would pass the capacity check legitimately, so the packing outcome
will be decided by the balancer side rather than the capacity check.
We can apply both series as posted, without waiting for them to
merge, and run the combination on the IC922s: your cacheinfo series
first, then Chen Yu's footprint series on top, and the same-boot sem
A/B above (enabled 1 vs 0, and aggr_tolerance=0 for the refused-
process case).

Happy to share the placement and per-task NUMA-fault snapshots, and to
run any experiment you want on the IC922s.

Jirka
