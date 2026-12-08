Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758031;
	b=ZPc3R4GMhxRFW8++nWDf7KWxmUg8tbLa9brsKXLNOL5KRCN/M2pTsIcrh3Wdw5aJSh/m
	 gIPd6VH8xdSk15dOYZJREVvtp8A6Btpi2r8qOT+lU45e7gFXoj4FZG6YJ+rr1gVB7ASJp
	 HgEWltzbD3I7U9yYRUdMXRONpKpyFvhxrpMzf3a5TKI//JpM35Bvz++oW1gVtpFm/V1Mt
	 LL+TYkRF24RgmvjEW68qIccxNKNwO1EnVdMDn4b6qz5/U1HM2Gnh6OylCPx5VWqDBHH2Y
	 gjwhrhdOoSW6cZ6VIJ3etRcoOOIyZ8MwLNqzvAVCOnKnLuOiXdvv4dgomGnTdL31hCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
	b=BdRyAc44DIe58yFLj00PkW4Mc67eGGgLnBaxMYKkl3N+JKpFbKPDthYxnf8WC+oy2tLg
	 PTClyErp/DCWItEgxSH3dwfrNpnIeeQbg2q4Ljv/su2r5bHmu2HQcRw1+xmYOa6JSkYqF
	 42wXT9RC9CV9j3v+uPT1y6B9tQo8zj2nx+X+nLvg+bPK6HyorZlbyNbALuZc5GhqETiJx
	 W8cK/YjUxehg+ShaEy2WmRfnkfTQvZR+paGGe0NQzky9pcqw1eYCJ+SuZ1QuCui2I1qnE
	 o80fUAX3Ni22u6KyEEmVzQwunJIbmzWNpgMux4/VmhRieusHrTd1eKqgalpOe/Gz9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NnwnEBSA;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63356606A31D
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 19:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63356606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NnwnEBSA
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-943e8d35f74so23610285a.0
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 11:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796758029; x=1797362829; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=NnwnEBSAVewGkEuyjP+UP+TX+CS4jrdYaiUM7xVVk/g28YMAMymSkwkZpTX1VrBypY
         VJGIv74jRKcbL3cI0iajn1TR1as8UyM6Bs+nVjVTELDRuyVnTyoM+PCxb9PHMpJl8pTJ
         SsvZW1JZm7CCo+SQLkEL6Q/usAG6uR/J1eX5p7Pf9nZw5s1spHvVgSgNJEUnQe/UrLmt
         vQYiZQ1Sm7TAlOKdoGBdSlwTNuILbNarqwLxyt3qtpV/jJ0tlVi8wyYlYkNRhvucT1x1
         nYD0T9wNwqhlRQUTRslOTtt9NG6N2nOf2p2rpuHXvq3r50ySIwx4uypmIQ/gfwEtaXV9
         OZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758029; x=1797362829;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=hP+0xxvUgcyDyOHYHLKh90j0B5FRZ1U9xsrvsul70UEziperRw4KyxHvZzQqxSw8Xc
         SUhff2Ic9JFBhabKHFs5rRhxTWWLkLJ9mEHnDkQStaSSBzI9VrFSD0/H7Lz6KjXtmB84
         ZxJzA1+/a0WnVOxa50gP2f1sT6ZeXApuNqKoIfDwNin5kgJiHYwA5Qjh9AMCNXrCTJVe
         u0jJs1p7Sy449Qoi1F1VCO+M+uiAgWqpsHS4hh1spIISkAHgrUDqz2+viPTHvLcnM0yf
         Sf4IMZYxXU8ogUhZeeMneNMLMXogEjUKAL8wpWTiyqmA/eWkBfUST21ysdAReVoqrL9E
         2wtg==
X-Forwarded-Encrypted: i=1; AL+hErFgbyNzEz7Z1voXpwUYNLW4vzUeKpRWbqqSUw71lzroOuOLsTWUeLnNHPLgDPRn8Rl0AcZ4rAflDrxutw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rwmKV/IKK2UxzxIUF2eqVJO0Km9cESvoMdfmXp26lUa4d2KfY
	nQguBzgwpAOs6kg8j7fI3lIPtACNq476yhPXxY7UdoY1eQCPOtfq/9v/MA/h8X1bd1I=
X-Gm-Gg: AZFdTZe6MH+hDEbRwtKilEg6vBfV+5oLQttEPonTsSHiEEwYKbE93cIztopXiFcGjQG
	oKrcM3o5AdslFw3UgLV3eYrN6kbTk07RCFJlO0CbBEEl5IOSWZlzlttJGU5uYxLN+W/vnADEVKW
	iJfRojjgIxdEA6yof0PEMahPIX07S09RA0jhiXaVGuJ4W6okjzs256MIQjoMqWqnbFMIifQlxOl
	Hxy5Jg53SUjqhwY9vDXwdrImHq9GN/+oQAoX1oQ475AsEPeq3miKHfBAkaBdBKtI8OTopHzS/AM
	xi83Y3fI2nIiWtIvOagtsx2SnvHpcFq8TYtJPCnpijNKtbtFsfOsEDqK9qPuqdRKKyqRUORwy8u
	1DVpCJuKsl6hFan1BHQM1zmmP7zMTBYxc9h09nRwGSsYapZlaDsdMSUgg56rdvfjgI4ccQ2hiXQ
	UoUdVvoC8yeVvhHorfYnwRu3wMbppyctokn1gUvaHjFhePHtl5De1VPeOl78p7hro1nV0RLyTDe
	PIE16IUFtkzWijYhvr7OQXlIMc7DWKI00n/pvO713/efgSRXJow8BbKZKzItAsE9Rep5XVKMewn
	sYm+BXnPnX+8Qfa66Qyc0+ERH9aXnHv5PZn8QnXJaa2X5RJ7UE3N961JeihC8hagOmGLT8RSwBB
	rOamlAuE=
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr94230185a.46.1796758029197;
        Tue, 08 Dec 2026 11:27:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f82c7sm236885a.11.2026.12.08.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:08 -0800 (PST)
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
Subject: Re: [PATCH 18/60] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: gourry@gourry.net, Yury Norov <yury.norov@gmail.com>, 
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
In-Reply-To: <awMbTMt2M876rTy9@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <20261120-private_nodes_v6-v1-18-74f5f9a115c2@gourry.net>
 <awMbTMt2M876rTy9@yury>
Date: Tue, 08 Dec 2026 14:27:03 -0500
Message-Id: <179675802355.2841792.17344328811543103384.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-22 11:41 -0500, Yury Norov wrote:
> On Fri, Nov 20, 2026 at 01:09:09PM -0500, Gregory Price via B4 Relay wrote:
> > From: "Gregory Price (Meta)" <gourry@gourry.net>
> > 
> > set_recommended_min_free_kbytes() reserves two pageblocks per populated
> > zone to help THP allocations avoid fragmentation. The reserve serves
> > ordinary allocations, which use only common memory, so count only the
> > zones on N_MEMORY_COMMON nodes.
> > 
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> > ---
> >  mm/khugepaged.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> > index 2dc4245814df..a930d99f89da 100644
> > --- a/mm/khugepaged.c
> > +++ b/mm/khugepaged.c
> > @@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
> >  	}
> >  
> >  	for_each_populated_zone(zone) {
> > +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> > +			continue;
> 
> This is the 2nd time you add this check. Maybe fold it into the
> for_each()? Assuming, you keep N_MEMORY meaning unchanged, that would
> look like:
> 
>  #define for_each_populated_zone_state(zone, state)            \
>          for (zone = (first_online_pgdat())->node_zones;       \
>               zone;                                            \
>               zone = next_zone(zone))                          \
>                  if (!populated_zone(zone) ||                  \
>                      !node_state(zone_to_nid(zone), state))    \
>                          ; /* do nothing */                    \
>                  else 
>  
>  #define for_each_populated_n_memory_zone(zone)                \
>             for_each_populated_zone_state(zone, N_MEMORY)
> 
> 

After taking another look, we only seem to use this check 2 or 3 times,
it may not be worth the additional generalization.

I think i'm going to leave it for now, and if we decide the pattern is
likely to repeat, we can add this cleanup on top - for now it's not
much of a reduction.  Once things settle the patterns should be much
clearer.

-- 
~Gregory

