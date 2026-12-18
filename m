Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563762;
	b=Ki/72Tq1t/VGJFrO5wak8j+CpU7AEecCz00aXr+NDXukInuFunr12cLFPbf51l1BR6Nq
	 OKDFd7SCK9xSeuSN7ltxz3D96a4r234w+Z6wdzfwMXHExwT24rdp0ZzARAbpNZGHy/Pe1
	 iPQUnPGktiX8JmKhy0/bm9UKe8Ml7nohg9NVcT84lPjupbR4fpMVFGZKdy97RXb7W5GRC
	 8B+1W78y43O3SnnHXJDDHw6N/zmk0Pz8wlxU7ad3wD2+cyL2c8xtcEronPqb4lNYm3X4M
	 EA+ORyDA4LR6g+BFwnzObtibs4VbqlFhRrQl6o8LlamXrDa2PAcKGE4FhqiKKqxbqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563762;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=ZQgkTnYInNQobvFtVWWqknGi8meNAIN6V5M5fVhaqF6Bgj9vFB6MBsinWI3su/mOmXs/
	 X6fKnltNX+Ygxji1mv8BW2yrG8rlYvjEbuOG2RNpoTvFRaZBy+xfYjE6bCj+t3q8/40QR
	 83GZryoPwQUiKcEAM+yNnHomQG3jJQEj0S6lvtn15i/Uz7JwF9L/nleGOYR3k8jWMRp7S
	 EZ4ZB+2lsZwlQCx8Ons0TFJRC+ds6tLhLbtRfdPF1y25OcTD8FRT9jWl7dvC7rkXvRJQL
	 YOmes4s4myd+p3depc4upx/ePqr8Nw/8DVKlPhBPa2o9ow14no2XkIL9NJRef/kg6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA11606A31D
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 03:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EA11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tbal+QqH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797563760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
	b=Tbal+QqHaOnOPZvf0RMLE1rNVgZYc0lpVHH/R+yIDTzAa8apENRaskyUynFHXQElIzZN3I
	ucGHG9AfX3e/IVDGjt50ZcBbtcmbcS6Isv+hR2js6PpmexiKt8f3B2Wyd2YUsorb5tBGDD
	57a+v8HqLIVp5/P0o8HA786GGFgoRKU=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-zs7VKQImO82g8v6nicQ2sQ-1; Fri, 18 Dec 2026 03:15:58 +0000
X-MC-Unique: zs7VKQImO82g8v6nicQ2sQ-1
X-Mimecast-MFC-AGG-ID: zs7VKQImO82g8v6nicQ2sQ_1797563757
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so430222e0c.0
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 19:15:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563757; x=1798168557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lfKXi24SZ45oJnEa6pccdLHr/lH8rWaj4xHsIkDK6eQ=;
        b=K5Hj3brW+LIwFWZKL3GiSxlFRwt0xPPJfAv/00JK+HLvA+knf8HOMjWHp280xZYGMf
         sQpttwU12HSHfVArQfBiJjNCh0xqUJySX7IBP6L6o0ksrBw0rJxTLpr1RdUZSiPFvChJ
         DehNATqGPIRAwiToLD6e97FmBEbgiWvWpAZtb1h1xb0r8ymJPkMAPs0kyOGu3NsxSJl3
         C3yRwsSFkIqtn6Bejkfx80BqqVJ5RdixdjCZ5AM7zlnQJuDFMIuYILda90j9qW96oXTr
         hYrupgohHTOMNC8updAAEMu1VsQwQ5+7eqwEV4Gx3C1EqXBVe9TSHT5aNftsrJhdhI0B
         2Ssg==
X-Forwarded-Encrypted: i=1; AL+hErFhETI/QwFVNhTfWp+79N7rhedueB8X5divmCV35NUWQykZekQUeYB52/Bbb5gT5uY0OZYxQJYoWo/SEA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdFprDOwAn0WpnGNpSY1OHfGq/+zpaU/wqEnhulf3qT+LmJQ7q
	YwJXsJggqTA+F54kDwZm0zhmdZDr8akU6I+j77otrXn3au9MPGTqpU1cblhhRsmTUPEFm4PzAT9
	hCXppb81CMRcjBTf7rByAqbBOCFUlR3MXjKM2vMFC8pQOeODo4m13D0x4ogn7ZtXvTcBaqRIht4
	StdQLt0Lyv65SSkbiFAlJWTpMLtzoKkok6ADSQX4k=
X-Gm-Gg: AZFdTZf6pUzfAjPwmzl9jzYi619LU0UeNRr7PQEKwxVqwq1l1EQiQcSuMVjqYMB19QB
	gsCh7vKVhIkiiLoSxT4Y3iRttBiOeRIeoynPHVmgq8x1AFn63jqcp2oqDBofkZcORHDLvxbdBzR
	WsIF8R5zaqI5YxMHWrJQ6ph50BHR0IUWBGvxpNlOdXgu8wm66sWR0qEzVZqJLkRc8JvJg=
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id 71dfb90a1353d-5f1bfb641cbmr2017568e0c.8.1797563757335;
        Thu, 17 Dec 2026 19:15:57 -0800 (PST)
X-Received: by 2002:a05:6122:616b:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f1bfb641cbmr2017567e0c.8.1797563756838; Thu, 17 Dec 2026
 19:15:56 -0800 (PST)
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
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 04:15:44 +0100
X-Gm-Features: Aa3M54oc_sduykoHz8oklvo1rYrETs3A85O-M_5mRZaXiF5hEu3tE-sYl39WLYE
Message-ID: <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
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
X-Mimecast-MFC-PROC-ID: Sp-3XuRn1szAU7wyQrjjzfraCgsMgDwaGoO6W98D870_1797563757
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shrikanth,

On Mon, Dec 14, 2026 at 11:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm=
.com> wrote:
>
> tl;dr
>
> llc_bytes is used by cache aware scheduling for llc aggregation
> decision. It derives that using cacheinfo framework. Since powerpc
> had custom sysfs implementation, it was filling llc_bytes as 0.
> This effort is moving powerpc towards the generic cacheinfo.
>
> Sudeep, drivers/base/* maintainers,
> can the changes to drivers/base/cacheinfo.c go via powerpc tree? or
> should I split it up? (which may be confusing without context)
>
> Thomas, Peter,
> A new entry CPUHP_AP_POWERPC_OF_NODE_ONLINE is added to hotplug state to
> setup the of_node referrence at the correct place. i.e part of PATCH 7
> It is for powerpc only. can it go via powerpc tree?
>
> Peter, Ingo,
> There is removal of powerpc comment in sched/topology.c.
> i.e PATCH 9. Can that change go via powerpc tree? or should I send it
> out later separately?
>
>
> I have identified three independent patches around during review or
> while going through sashiko's finding. I will send out those patches
> separately.
> 1. sched_ext's deriving llc mask is wrong. It should use llc_mask
>    instead as it is more accurate information.
> 2. __store_smt_control file doesn't check cpu_hotplug_disabled. Based on
>    what is expected from cpu_hotplug_disabled, it ideally should.
> 3. powerpc method of finding present CPUs for DLPAR Add/Remove is ineffic=
ient.
>    It has cost of O(num_present_cpus * nr_smt_threads), instead it could
>    be O(num_present_cpus + nr_smt_threads) by finding the first cpu.
>    After finding the first cpu, it is always going to range of
>    [first_cpu, first_cpu+nr_smt_threads-1]
>
>
> Detailed cover-letter:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Context:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This is another attempt to move PowerPC to the generic cacheinfo
> framework and is a spiritual successor to the earlier work from Sudeep
> Holla [1].
>
> The current motivation comes from enabling Cache Aware Scheduling on
> PowerPC with the llc_override kernel parameter [2]. The scheduler obtains
> the effective LLC capacity through get_effective_llc_bytes(), which uses
> generic cacheinfo. Since PowerPC maintains a separate cacheinfo
> implementation and does not populate struct cpu_cacheinfo, llc_bytes is
> zero and the byte-capacity check effectively disables cache-aware
> placement once a process has a visible memory footprint.
>
> Rather than adding an architecture-specific fallback for the physical
> LLC size and sharing information, this series moves PowerPC to generic
> cacheinfo. This also removes the separate PowerPC implementation of the
> cache sysfs interface.
>
> The series has been tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved on the tested systems.
>
> Challenges:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. A PowerPC firmware cache node does not always identify one physical
>    cache instance. On Power11, one firmware CPU node can represent eight
>    threads, while ibm,thread-groups divides those threads into two SMT4
>    cache-sharing groups.
>
> 2. PowerPC device trees commonly describe unified caches using d-cache-*
>    properties instead of the generic cache-* properties. Some older
>    PowerPC device trees also describe unified caches using cache-size
>    without an explicit cache-unified property.
>
> 3. Generic OF cacheinfo currently has limitations with split caches at
>    L2 or higher levels.
>
> 4. Generic cacheinfo normally retains per-CPU cache leaves across CPU
>    offline and online operations. This is suitable for ordinary hotplug,
>    but not when pSeries LPM replaces the firmware cache topology or DLPAR
>    detaches CPU and cache nodes.
>
> 5. Generic cacheinfo runs at CPUHP_AP_BASE_CACHEINFO_ONLINE, before the
>    existing PowerPC dynamic CPUHP callback associates cpu_dev->of_node.
>    For DLPAR-added CPUs, this causes generic cache discovery to fail
>    because the CPU device's of_node is not yet populated.
>
> Solutions:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Allow architectures to provide cache IDs derived from physical
>    cache-sharing topology. PowerPC uses the thread-group masks to
>    distinguish hardware cache instances represented by the same
>    firmware cache node.
>
> 2. Extend generic cacheinfo to read d-cache-* properties for unified
>    caches while retaining CACHE_TYPE_UNIFIED. Also recognize the older
>    cache-size convention when identifying unified cache leaves.
>
> 3. Add helpers to invalidate retained per-CPU cacheinfo and to tear
>    down and rebuild the complete cacheinfo hierarchy when firmware
>    topology changes.
>
>    During LPM, the existing CPU hotplug read lock is retained across
>    cacheinfo teardown, device-tree update and rebuild. This prevents
>    CPU online/offline operations which accesses the cacheinfo leaves.
>
>    During DLPAR removal, retained cacheinfo is invalidated after CPU
>    hotplug teardown and before the corresponding firmware nodes are
>    detached.
>
> 4. Add an explicit PowerPC CPUHP state immediately before
>    CPUHP_AP_BASE_CACHEINFO_ONLINE. The resulting ordering is:
>
>        PowerPC associates cpu_dev->of_node
>        Generic cacheinfo initializes the cache hierarchy
>        PowerPC creates the remaining CPU sysfs attributes
>
>    CPU offline runs these callbacks in reverse order, ensuring that
>    generic cacheinfo is removed before PowerPC releases the OF-node
>    reference.
>
>
> Testing:
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> The series was tested on dedicated and shared Power11 LPARs and
> PowerNV (Power9). The existing cache sysfs hierarchy and values are
> preserved. Generic cacheinfo additionally exposes id and uevent.
>
>   - Normal boot on dedicated LPARs                 - Success
>   - Normal boot on shared LPARs                    - Success
>   - Normal boot with lockdep on dedicated LPAR     - Success
>   - CPU hotplug (dedicated and shared LPARs)       - Success
>   - CPU hotplug with lockdep                       - Success
>   - LPM cacheinfo teardown and rebuild             - Success *
>   - DLPAR CPU remove and add                       - Success
>   - DLPAR CPU remove and add with lockdep          - Success
>   - DLPAR add of CPUs not present at boot          - Success
>   - DLPAR reuse of CPU IDs from another NUMA node  - Success **
>   - Normal boot on PowerNV                         - Success **
>   - CPU hotplug on PowerNV                         - Success **
>
> ** verified in v2.
> *  verified in v3.
> (Given the code changes, I expect v4 to hold good in above cases)
>
> Validation script:
> https://lore.kernel.org/all/d76a72b5-e489-47fe-81bd-a3bf5935c209@linux.ib=
m.com/
>
> The script compares:
>   - Cache hierarchy and attribute values
>   - Online, offline, possible and present CPU masks
>   - lscpu topology, excluding the newly exposed cache ID
>
>
> Limitations:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. sched_ext enablement is the only user which could access info_list of
>    cacheleaves outside of hotplug handlers. It is unlikely that any
>    admin will do that during LPM window, but it is very rare race.
>    sched_ext should instead use existing llc_mask. patch will be sent
>    out separately for it.
>
> 2. Generic cacheinfo can fail CPU online when cache hierarchy discovery
>    fails. The previous PowerPC implementation did not propagate such
>    failures, so this is a change in behavior.
>
> 3. Full cacheinfo teardown and rebuild reuse the per-CPU hotplug callback=
s,
>    which repeatedly update PCP state and scheduler LLC capacity.
>    These intermediate updates are redundant and may increase LPM time
>    on large systems. Batching them can be considered if needed.
>
> 4. PowerPC releases CPU device OF-node references during CPU
>    hotplug without synchronizing against lockless dev->of_node readers.
>    This is a pre-existing issue. The DLPAR cleanup added here follows
>    the existing lifecycle. The broader reference-lifetime issue is
>    left for a separate fix.
>
> Future scope:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> 1. Moving PowerPC to generic cacheinfo provides the physical LLC size
>    and sharing information required by get_effective_llc_bytes().
>
>    The llc_override series [2] will use this information to scale the
>    physical cache capacity to MC or package scope. The information is
>    also used by the page allocator.
>
> 2. Investigate remaining cacheinfo failure-recovery cases if they are
>    observed in practice.
>
>
> If the generic cacheinfo conversion is considered too intrusive due to
> the required extensions, an architecture-specific LLC information hook
> remains an alternative.
>
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.
>
> Patches and changelogs were initially written by LLM under my guidance
> and I have gone through all the changes and ensured it is correct as
> per my understanding. I take the ownership for the patches.
> I have kept the tag still. I know it isn't mandated anymore.
>
> References:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/all/1424715500-21725-1-git-send-email-sudeep.=
holla@arm.com/#t
> [2] https://lore.kernel.org/all/20261123124730.1466978-1-sshegde@linux.ib=
m.com/#t
>
>
> v3->v4:
> - fallback to using cpus_read_lock across LPM. This simplifies
>   the locking order and race cases there.
> - Query the index once to avoid repeating device tree qeury (PATCH 3)
>   (new)
> - Add support for higher level split cache. (PATCH 4) (new) (Given the
>   severity of the report, I added it before any users of powermac could
>   report and also change seemed straighforward)
> - Keep rebuild best effort instead of any rollback.
> - Remove any stale of_node reference of an offline CPU (PATCH 6) (new)
> - Simplify register_cpu_of_node logic now that stale reference concern
>   is addressed already.
>
> v2->v3:
> - Don't take the write lock across device tree update since it
>   can run potentially for a long time.
> - Also use cache-size for calculating unified leaves (sashiko)
> - stale dev->of_node for CPU never onlined and potentially DLPAR
>   removed/added with different FW node.
>   Check and update the of_node reference on before online (sashiko)
> - Use of_cpu_device_node_get instead of of_get_cpu_node since the
>   new hotplug state always sets it before cache_info hotplug handler.
>
> v2: https://lore.kernel.org/all/20261127152242.306333-1-sshegde@linux.ibm=
.com/
> v3: https://lore.kernel.org/all/20261209141544.388107-1-sshegde@linux.ibm=
.com/
>
>
> Shrikanth Hegde (9):
>   cacheinfo: Allow architectures to provide custom cache IDs
>   cacheinfo: Support unified caches described by d-cache properties
>   cacheinfo: Get index once while setting the cache properties
>   cacheinfo: Support higher level split caches
>   cacheinfo: Add firmware topology replacement helpers
>   powerpc/dlpar: Clear any firmware node info of an offline CPU
>   powerpc: Set CPU device OF node before generic cacheinfo setup
>   powerpc/cacheinfo: Move to generic cacheinfo
>   sched/topology: Remove stale comment around llc_bytes on powerpc
>
>  arch/powerpc/kernel/cacheinfo.c              | 993 ++-----------------
>  arch/powerpc/kernel/cacheinfo.h              |  13 -
>  arch/powerpc/kernel/sysfs.c                  |  46 +-
>  arch/powerpc/platforms/pseries/hotplug-cpu.c |  50 +
>  arch/powerpc/platforms/pseries/mobility.c    |  10 +-
>  drivers/base/cacheinfo.c                     | 189 +++-
>  include/linux/cacheinfo.h                    |   4 +
>  include/linux/cpuhotplug.h                   |   1 +
>  kernel/sched/topology.c                      |  11 +-
>  9 files changed, 353 insertions(+), 964 deletions(-)
>  delete mode 100644 arch/powerpc/kernel/cacheinfo.h
>
> --
> 2.52.0
>

Tested on an IC922 (2x POWER9, PowerNV, SMT4, 160 CPUs), backported
onto a RHEL 9 kernel together with Chen Yu's footprint series.
Patch 1 needed adapting there because that kernel has no
cache_of_set_id(), so the id path was not exercised.

Cache sizes and sharing in sysfs match the stock kernel (L1 32K per
core, L2 512K and L3 10 MiB per core pair), there are no cacheinfo
warnings in dmesg, and llc_bytes is now 10 MiB. Cache-aware
scheduling then behaves as designed: memory-heavy NAS MG is kept out
of aggregation, and small multi-threaded processes are aggregated.
The stress-ng sem side effect is discussed in the footprint thread
and predates this series.

On your patch 4 question: L2 and L3 are both unified here, so no
split caches on POWER9 PowerNV either.

One small sysfs difference: besides the new uevent files, L2 and L3
now show ways_of_associativity =3D 0, where the old code did not create
the file. The generic code treats 0 as fully associative, which these
caches are not.

Tested-by: Jirka Hladky <jhladky@redhat.com>

Thanks,
Jirka Hladky
Red Hat
