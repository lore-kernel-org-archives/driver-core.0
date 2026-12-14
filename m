Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276161;
	b=K9SjvJxozl5x31X3a+aWDcoNDP6QZ9pekeLXWNLkHb9VpXtUUL/GTncHxU8WSig6Vc8h
	 KR3wTDzQd5nWruBpctfBqJL3R9gaJ/cLVzbznPdlZKgrIQzzPUs5Hf5PxRzMzaSqVn2me
	 YNvdS8los1BzLWckeqLn9YKhNfDbD+kw9QKxe5DONAMXu1MSaITWAQkUYCY6GdX0Pl/Fv
	 DxMJXKB2neVvsgKdfQ4jtlXl7BPNKIRUM1H4+hLGPV5QBudQdiggEgdg1jevc7JOwbU6I
	 DWhjzKbeH4grP8HSHDW5zC3Ytf4ssxIeZ9lLJWEMe9O7mS+V+qFt1x//Buf1I3PPjig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276161;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=G0dXdQ7MXoGeR/8+nEzGM2KjMAKNkFt4/44hfi0w+csU17oVDN9R+7Vi0hZYtIE2kurD
	 SMayvSCdImdEUdkUL1mpiDU1wRY8RqnXLa1Rw3ZDR8r/y05DNv3Y4lB13OE/UucRDqTnw
	 DYmNRKf4IkPgrGfty4ses/Nuz2K+EnIzMaNlfN/w/DBXb6P3uTTt/i+nhPzbsje7yWCI+
	 PbjC6Rui8LEfyCivdD9+3OqxCbO5cnVKUX9y/cqo+0gsKN4jnRvDS9R9wB7vQc+bQa7Cv
	 HMXvd4Gw8SjgHCLowUb9Db652zKd1Hl2gcCisb9HgD4aPNj/OzLZ1jh05Myj+okYk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=emKpBUIp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72074606A31F
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72074606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=emKpBUIp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797276159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=emKpBUIp9KrEG1Dc8EJbMoRwwzBT5Q6R2AwyjJ1EmN/PTtvbtvOUd3nxtcxTIQv636cZ7/
	yRIvCzq7X+nkQVvYWEwhoE0CpHRp7hDcOKvwgu0WgFDNqU9zYuHZ7Qa3pDaWjoOPb/3QzQ
	1rZz1qQj4zOvGzVGOgwrOyWpJbDHsz8=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-497-u15VqoOhNhiz5svjmj9bCw-1; Mon, 14 Dec 2026 19:22:37 +0000
X-MC-Unique: u15VqoOhNhiz5svjmj9bCw-1
X-Mimecast-MFC-AGG-ID: u15VqoOhNhiz5svjmj9bCw_1797276157
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f02370d352so509434e0c.2
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276157; x=1797880957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
        b=v5P1PAbxrjKFq2yC1UrnjePyw7IxEdAxWtfKYSqcZdoNDQeqEnD5LSAPEekrgqbUlB
         ed9b8AgBPT95GeH00RDh0d4RV7Zn4rpZ8+RYUtfJbQAvqEsXdDJxUc/uspqBUHQ5fKYp
         vfWTo92pYs7I6B8as20U7aoDd3snH2O++oWgO1JOgLoljKeqORE7Vo03o5n/LHPAdFno
         YPQE4dYpYf90SquCCdLw7sMvSOc9a8NZ2YbRLd3mnSUdpaVbTglznd8LKrftgijKj5OJ
         IkWlwPM5CaL6HbWMXJNKmPHCLI/lpb++f0FDqKAhugqDRPdR/quZwRbgDQgrORexGprh
         wlQA==
X-Forwarded-Encrypted: i=1; AL+hErF1xOf4hI6Heaq/PCFvQdEIL4JuYWfBP8KdtFXIrkDVt/jvd2ifBZC2GI7kAG1AhxJCNnLAzXCyrrmBRQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG59oNSxhUhwo9wPDuJKmvuvQ84ebDs4cnGRWZpIKDnV6RkhwdM
	fqNzFFrybHrspCWrvBbN6dCi8f+aNtcVKHxTA1nmqq1m759tyEcUm8p47Ef8gTqZfgMK6+l+ujZ
	kbYoyUEXBE2QTdwkGPP5UxiyhWlgYyRaopHIU0MtyEjasynX22BYEQGWbule/++S2mrYXib8ezL
	79gSnTBJpaTaVwnqreNg7x/Q8RBbUiYEqcIrtdx5g=
X-Gm-Gg: AZFdTZddZrkCk/j7YZi1inStT5z+MpqNq8ZBdj89A2WVuMnYW8F14G1mTq2PigkWsuv
	4MXfdkc/qfsw9ErimAGz4dvrPeShs/q43cCYWZbEmrFy9jhKAMtrRpt9FVmkbnTUitiGzqyRJLk
	ASSAUW42K0x4prE2ceY2sFPwrLp/wCi0uutVGPKf/Ok+VlTI+8DB5ZiXEBc8SQovhmfyo=
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f17ea2b52cmr4135828e0c.3.1797276157009;
        Mon, 14 Dec 2026 11:22:37 -0800 (PST)
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id
 71dfb90a1353d-5f17ea2b52cmr4135819e0c.3.1797276156542; Mon, 14 Dec 2026
 11:22:36 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <20261214104354.200832-2-sshegde@linux.ibm.com> <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
In-Reply-To: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:22:24 +0100
X-Gm-Features: Aa3M54rht-lZtKWzQ3a1Z_X3quDkb7bB0mdrRzB_cDPntFeoYf5xGIMNxAz8uRA
Message-ID: <CAE4VaGCHtWsxrUa9g9RM5=70Oosmw=zTGuDfMjm0FegJcXdyRg@mail.gmail.com>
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
X-Mimecast-MFC-PROC-ID: qiR6wouXKUliez6wDjdCqzvTVCHXjxJDPHuEJYvxt2U_1797276157
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:16=E2=80=AFPM Jirka Hladky <jhladky@redhat.com> w=
rote:
>
> Hi Shrikanth,
>
> Thanks for looking into this.
>
> On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> > Are you on powernv or powervm?
>
> PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
> and the run's test properties record CPU_SCALING_DRIVER=3Dpowernv-cpufreq=
.
>
> >> stress-ng sem regresses 29% on this machine, starting at the build
> >> whose only kernel change is CONFIG_SCHED_CACHE=3Dy.
> >>
> >>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>
> > What's your scale value?
>
> The knob is left at the default, aggr_tolerance=3D1, so
> get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
> and the thread-count check (mul 1).
>
> > With default, sd_llc_size =3D 4 since LLC is at SMT4 core.
> > So effectively,
> >         !(grp->nr_running_avg * 5 < scale * 4)
> > So if the scale is 1, then almost always invalid_llc_nr =3D=3D true.
> > So it shouldn't aggregate.
>
> The LLC spans more than one core on this machine, so the check
> passes after all: the cache domain is a core pair, 8 CPUs.
> lscpu (from the run's raw data):
>
>   POWER9, altivec supported
>   CPU(s):                160
>   Thread(s) per core:    4
>   Core(s) per socket:    20
>   Socket(s):             2
>   L2 cache:              10 MiB (20 instances)
>   L3 cache:              200 MiB (20 instances)
>   NUMA node(s):          2
>   NUMA node0 CPU(s):     0-79
>   NUMA node8 CPU(s):     80-159
>
> and the first cache domain from lstopo --of console (trimmed; there
> are 10 such domains per node, 20 in total):
>
>   Machine (1019GB total)
>     Package L#0
>       NUMANode L#0 (P#0 507GB)
>       L3 L#0 (10MB) + L2 L#0 (512KB)
>         L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
>           PU L#0 (P#0)
>           PU L#1 (P#1)
>           PU L#2 (P#2)
>           PU L#3 (P#3)
>         L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
>           PU L#4 (P#4)
>           PU L#5 (P#5)
>           PU L#6 (P#6)
>           PU L#7 (P#7)
>       ...
>
> Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
> pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
> naming quirk you may find relevant for the cacheinfo work: hwloc
> reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
> MiB (20 instances)", so the 10 MB slice appears under both names
> depending on the reporting path.
> With a stress-ng sem process keeping both its threads busy,
> nr_running_avg settles at 1 (the integer average with divisor 2 never
> reaches 2), so:
>
>   !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
>    =3D !(1 * 4 * 5 < 1 * 8 * 4)
>    =3D !(20 < 32) =3D false, valid
>
> so invalid_llc_nr() lets these processes through, and the capacity
> check lets them through too: with llc_bytes =3D=3D 0 a zero-footprint
> process compares 0 < 0. Both gates pass, and the processes stay
> aggregated.
>
> > with scale =3D=3D 1, one shouldn't see all threads on 1 SMT4 core,
> > while other cores are completely idle. That is expected behaviour
> > irrespective of SMT value.
>
> To be precise, the packing is node-level, not within one core: the 32
> busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
> its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
> empty (32.0 / 0.0 placement samples). Without CAS the same run
> spreads to 21.2 / 10.8. The cost is staying confined to half the
> machine with SMT4 sharing.
>
> One more data point that may help: we ran the RSS-floor version of
> these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
> CAS series) through CI on both IC922s, and it does not recover the
> sem loss: the patched kernel is -20..-23% vs the same backport built
> without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
> unpatched CAS level, while the same kernel recovers the analogous x86
> case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
> baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
> zero-estimate window on x86 but does not restore the spread on
> Power9.
>
> A same-boot A/B on the unpatched backport (CAS as in v7.2, before
> these fixes) points at where to look: with aggr_tolerance=3D0, where
> both gates refuse every process (scale =3D=3D 0 makes invalid_llc_nr()
> refuse all), the threads still stay packed, while enabled=3D0 spreads
> them. So a CAS path steers refused processes. From reading the code,
> two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
> and migrate_degrades_llc() in fair.c, and the fact that the refused
> branch of task_cache_work() resets grp->cpu but never
> p->preferred_llc.
>
> I saw your "Move powerpc to generic cacheinfo" series today. If I read
> the cover letter right, it is the missing data layer for exactly this:
> with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
> "disabled on PowerPC for now" state can retire. Two things our IC922
> data suggests it does not cover by itself: the zero-footprint window
> (a process that never takes NUMA faults still fails the capacity check
> open even with a real llc_bytes, which is what the RSS-floor patch in
> Chen Yu's series addresses), and the residual steering above, which
> lives on the scheduler side. One thing worth testing once both series
> meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
> would pass the capacity check legitimately, so the packing outcome
> will be decided by the balancer side rather than the capacity check.
> We can apply both series as posted, without waiting for them to
> merge, and run the combination on the IC922s: your cacheinfo series
> first, then Chen Yu's footprint series on top, and the same-boot sem
> A/B above (enabled 1 vs 0, and aggr_tolerance=3D0 for the refused-
> process case).
>
> Happy to share the placement and per-task NUMA-fault snapshots, and to
> run any experiment you want on the IC922s.
>
> Jirka

Apologies, wrong thread - this reply belongs to the sched/cache
series discussion ([PATCH 6/6] sched/cache: Use the RSS as the
footprint floor until the second NUMA sweep). Please disregard it
here.
