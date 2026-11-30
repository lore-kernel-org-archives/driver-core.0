Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064095;
	b=IvrAOirL1qu7b5lLmqtCBISeQWLQzYLaQJ4HD0K/RAuOPyaTpAKSROzIuTkdWfd2O1ti
	 HpsPsaw7iAU6pmpWe6hYEtrxDLZ2huAou/6Y3lwtEZPuQPkPzzSZMG2BSLmKOIX90qbzA
	 SJ++RLcWJQYg2qz9TEpLpk1N3TwucUnHff5IYPbKfVeFC0XUxfi2FezBWwV19fI2L3dEv
	 0Fjvf6URdCHhsmwgpk/9FAK/3ApAWson557f2DI0qWpXt+blzCuIMMs6hzKxrJxZKMxog
	 dtzqdIM+eEkytvK1gei033Kh27hpt2wX7d9VFw4qfs6wEwFQQAl6EUkEnlEEe8bfHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
	b=X7JFRMBvTPDaGDSplQJyISZa2db7ur3U8UKmTIE5fu0UROnEUCrNnLwxqqnXXr3VgVcR
	 Fx8WPDbFmaIMBy1Gi0IKG8FpI7rR5TehygWM3nB+q+rMbSaPFx3unkgAKlwVesjwJ1eG1
	 ch51M5n4WJDOTkDzIu4U5692gk0zymWuCue3BNoPd62sqOfSOxKTTwsCYdZOwjwVrvmxU
	 pAc40ZHu9s+e7yP7pbjamPLIT1EdvxH0T+8Dzr9gLEfX+tSYuVKRo17bgEJhJs0OKBTP7
	 sE4soWayGa4jmIAmvNnek4vZCVr51sBvC7fduhlnctRRdSheSvAnT/XfFn7A4cFq3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rkjV6p0S;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D30606A32C
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 18:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rkjV6p0S
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so3503724137.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 10:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796064093; x=1796668893; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=rkjV6p0SAOTxkaSqm+Q/zZ0viQ9BlTr3tMQ2hYUiy4vtZQzNQsovZ/qw+fpXrbuoK1
         1LQWpxE9O/a0tS9/9zG7bATW12aLuNgpVyk/lQJhCy9v7GyqmeKQzTHsCZE1XW6nf9/I
         PwXIbngJsceANpZ7130hs3bQQp1ZkHliyAvp+ABv/5sscHnOIzhk0dcS6QSIwlLcqFq1
         LD/M6p0sjDNbRoJ3hW7ox5uqNSKN6w2BLJ8V2AtEmCO8/ywR99yO04uznK3frZ/wKnPo
         hzpGKkH0IcDJHwFG5F/XIVNbjfZ/SlKKn/6Oe59Gy6G9auy8/HJKXDG9Bpc/d7G7E+iQ
         Ax5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064093; x=1796668893;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZJe6O18K2umV4KCZxKsTmPZHRlah0z35PXJrLQPdcc=;
        b=ZYlrFLd+tthKxCKktLs7RJLT0B4b+9z/kJsp9dnupRwTO/t6F1wzvgMrpzUF4wEybw
         b5UXoQi67Lycp4o12pXSWH6Lx6q2S4B4eYovgldlrbI+ww4bMZdAD5PQre26fOq2A2D9
         anZYLpXPbeeb+7zZEQjzFTQZe+bs1cCKaIvhR+0e/hpoI1VmmxfdyFwSGuEt8Pt4UgUh
         REWlCxpgncgLmKhyjxyFcCVAh9kU3N0L5RkLC5+f2Ehu6UBXQDEj4yJnFGE10Hjn5Qrd
         ghmCUDul8mDpXCO9p+OHf/+ysxROBNIFBj8qILursL7o5ziuprZiCYVdnxYgj8p2vvfI
         920w==
X-Forwarded-Encrypted: i=1; AL+hErF7/b7/rhR24kXRAyVJIxHqCQ137Wc+M41e1wWVDlJdnJBKQ1i0gk+2czBiSKy/jCX1Uu6yTaborQWgkg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ukAPYgQ7ZET6ttEUXSwnJBetq/u7Usjkf+t6c+jII0Jf9qw1Z
	IKJnli2PrLKC94P3lTIpYxaAML/n2iVw3BH1xobe3iXkpNlmn1TmyFpk9KW8rUxRZ24=
X-Gm-Gg: AZFdTZf+9OsqkTCogoi3Jv+MDjQ4AURqHzXJwlhIIO8xLo9AqajR+/M2KEPXCAF2ZRm
	zEaOs8ab8+jKqNaTlg3VG2TOs4vzDZZlt14JFIDJQzVZHhZITYMAor912N0Ajtkk6jdLJ5Z1092
	RIjOX2MUe+m6gF+zRLlaOLp0pCGKnTjLGWJoXSRKOBd9x+CCkUgcdz0Ges7RoZVAneS+3i49pk6
	sxR050YRLfo4gG27W4hHbV6IUixiXrMwfdB2nW2bha+92JmBk09YhFUi8/zm5WJ0vPWhrmejfL1
	DOSNPg2nGJefJzBbyQYMZc6hTkaTf7bCLgCEcuIQ9+giuGwWm9B8u7RTQ6+bmpUAFPzi3JK9WAG
	vc4NDY0Sgi8f1Ms7r7H8C9IV9XKdBQ9MiyrH2uvpVpbYWvgQoRtJqopSE+qusohaaqdJAL1l9cZ
	4PtMV4YbU0ZYnMbsqdAXQnMQD7dTndNBvuhdVfDJp/CYmzAWqIp4d2hlYPpWX9ywi6kvN38owjO
	K1zBZQyGkHtjnz9pLe30q4AeIbyS+ICFbXZebf2i+fRtztjh6Np9286u8YpHjisXFnVGWZFJ3IF
	4/65Jrir4dvVCbWPM/c9sdSAjfKKiB1eSYzMKEG5kAM5hmtXkt5isQboUaDalCVmFC+d5jwmf2X
	Fd1fYwLs=
X-Received: by 2002:a05:6102:2ad4:b0:7a7:196a:84ea with SMTP id ada2fe7eead31-7d744311a7fmr20975026137.34.1796064093365;
        Mon, 30 Nov 2026 10:41:33 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b081csm299192426d6.7.2026.11.30.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:41:32 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/60] Private NUMA nodes
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awcbCkFUNfBp3ANM@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <awMdeK8O-5mffg2m@yury>
 <179537469194.412063.13456998694958645706.b4-reply@b4>
 <awNavE8dAGr-amfQ@yury>
 <179542121527.412063.3452837736734095837.b4-reply@b4>
 <awcbCkFUNfBp3ANM@yury>
Date: Mon, 30 Nov 2026 13:41:30 -0500
Message-Id: <179606409008.412063.14078709203102662193.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-25 12:29 -0500, Yury Norov wrote:
> > 
> > Patch count is not what we want to be optimizing for here.
> > 
> > Your branch carries the same code (+3 lines net actually).
> 
> Line count is neither the metrics.
> 

Right, i'm pointing out it doesn't appreciably reduce complexity.

It's the same code just shuffled around.

> > It also broke get_mempolicy(MPOL_F_MEMS_ALLOWED) - it now returns
> > memoryless nodes even if the system doesn't have a private node.
> >
> > > The more important thing is that N_MEMORY and the proposed N_MEMORY_NOALLOC
> > > is a disjoint, contrary to N_MEMORY and N_MEMORY_COMMON.
> > 
> > The proposal here is not novel - version 5 was also disjoint:
> > https://lore.kernel.org/linux-mm/20260720193431.3841992-5-gourry@gourry.net/
> 
> Alright, this is the important piece of information, and it's not
> highlighted in the cover letter at all.
> 
> For the next iteration, please use the [PATCH v7] tag to highlight that
> there's some history and background for the current design.
>

I recently shifted my workflow to use b4 prep branches and didn't
realize it didn't pick up the versioning, this will get fixed.

> >    N_MEMORY and N_MEMORY_PRIVATE are mutually exclusive states.
> > 
> > I moved away from that because it changes the definition of N_MEMORY.
> > 
> > The subset model is easy to understand
> > 
> > N_MEMORY               - a node has memory
> >  -> N_HIGH_MEMORY      - subset of N_MEMORY
> >  -> N_NORMAL_MEMORY    - subset of N_MEMORY
> >  -> N_MEMORY_COMMON    - subset of N_MEMORY
> >  -> N_MEMORY_PRIVATE   - subset of N_MEMORY
> >                          (COMMON and PRIVATE partition N_MEMORY)
> >  -> N_MEMORY_<FEATURE> - subset of N_MEMORY
> >                          all N_MEMORY_COMMON
> > 			 some N_MEMORY_PRIVATE
> > 
> > It's additive. Users pick the set of nodes they want for their purpose
> > and don't have to cobble sets together or remember special helpers.
> > Users don't even need to know about private nodes most of the time
> > (mempolicy being the one major exception here).
> 
> Do you support private nodes for HIGH_MEMORY? 
>

no in-tree architecture supports NUMA=Y and HIGHMEM=y

> 
> Does it mean that COMMON and PRIVATE is disjoint in this model(s)?

Yes

> If so, the COMMON is excessive.

No.  COMMON is the set of nodes that don't include private.

i.e. the set of nodes services / walkers / etc should use by default
unless that service explicitely has been made to support private memory.

Without common, anywhere you touch N_MEMORY needs to explicitly exclude
N_MEMORY_PRIVATE.  Rather than make everyone know that, you have them
walk N_MEMORY_COMMON instead.

> 
> I didn't understand the N_MEMORY_<FEATURE> passage. Can you please
> elaborate on the 'all this, some that' part?
> 

consider COMPACTION

compaction.c walks N_MEMORY_COMMON by default after the first set of
conversions.  This means private memory is never touched by compaction.

Later we introduce N_MEMORY_COMPACTION and compaction.c walks
N_MEMORY_COMPACTION.

A private-memory node-owner then registers the node with compaction
support and compaction.c is allowed to walk / touch that node's memory
because the feature gets turned on.

COMMON nodes are automatically opted into every feature (because they're
common memory - the kernel manages the memory by default).


> If common and private is a disjoint, you need a single flag to cover
> both states. Or I miss something on it?
> 
> Also, it looks like the 'COMMON' memory is one that available to MM
> allocator and other API. Maybe N_MEMORY_MM then, if you still need the
> name?

N_MEMORY_(MEMORY_MANAGEMENT) lol

N_MEMORY_MANAGED but that's equally confusing. this can be adjusted
whenever in the series, since it's a big find/replace.  I'm not attached
to any specific name.

-- 
~Gregory

