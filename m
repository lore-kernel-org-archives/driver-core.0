Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423306;
	b=Iry1T+AOLZ8C02bIgzmDpdSwtkpg5y57+PzPyix5P0Nb5AbskaTD4/vdYF4o52trFQAc
	 IS1gfqYuBnS8yDfsCKtBcXjcFl3GO/u05DR+6/2NFInOWKvAnU8X5jRxShdoXsLgi1wy3
	 y6uZo7DxMVaaBJ5dQq4Lk/WJyOrkdnejf0l3ed7pavggXf1bGmw4F3146e3A51Xdn8IxH
	 oKwgjGtw0KAykDcDMhtpdYDo4LyccJkniHoxY8cK4HwaLaUevL/hC0jsmVhwneW0oqz8B
	 Bp18E69BdkCnGlb+rfXxQTCEfcfxDADehA3dQd4JjMs/taEdvEx4LEpcOg4tpfABD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
	b=tEOtcIy0FnMxvOdxMrvqZrF0v4hIb3B7CHkAbUtKad5gCcYdtFYGkOheO3FWvApDRpWA
	 epJH/eJqwAkHpbLGQaw9ADXEONuAjSFct7rWz3h0n+QrfqjInudW7IdjOhreC+JCAMNDS
	 y9JSZfn9elp1c7SmW8z2wPotJmcpsMSv5Lx4/1pk3at94kHT7doQQLc0Gag09gr1kX3bU
	 ZRoFu0nd2yYup0TVxiuTULcaqO/epZkXSr+wL7sJa4T0USYKPsvIDux9/hFi8r0Rwkhnx
	 1FuxDLx5tiIqwZJnUcBASzyB4RFmplFmBTZp1I8pXYQX0bQyQfioPZzQbexBRyV2pSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFw+0tma;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA248606A329
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA248606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFw+0tma
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so980119a12.1
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 04:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423305; x=1798028105; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=SFw+0tmacEbZnA/WdLsmBMJs54U/4FydaAqEaGQiLAsglvE5VQdkBiomdKTveYryDx
         JsJZHwq0WcOVNLrCt/UEqbcEuoN4uA0tal3zIMl9+RVh9DS0tnR4y1cIvA2+Ve74EExm
         j/3vKQRc63i5v1b0fCdXn8SA2AJHcY8YiJdsw1JS/EgP97HIutF5OF1SeLEFhZ/oZVuo
         K8DFrr0T82xNssLrVOEhuZIh1xEdOHM8Yl6pa9Jo/V7gr8zoEIH/ktpgVXdO0HPLJQTm
         krU2G66h+czazEu0a3sa1wGnQ3OVjmdLsRUNJRHGMlB2KvnqyqQgO54L6+gdDgvLCoYe
         4c+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423305; x=1798028105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=Hd0FfQBVbJkGPHgDdgNLTXfOsBGDdoyp5EhomDiHVHxkzniwA26qDAhE5QWW+JYNL9
         Ub9EGNkmbDVV3sZXE3+QfsEt7SQ9eRMJt7vplIA72SXMUIqhAqx9PgGv2X0gASiPjzTn
         7UFtwxwkztjNWDL73XjI/KN7BVpHTK2Nb9hehVWX2fseqd0w3SYnL9kcgo9CYdtDDnx+
         jj6q9N1cjGEnxus65ihJrn6KHMtqOZM/lIMTlTDEE6bkBglRUVeiyvhlY/rtfdX+kchj
         Q11Qwo/5wM7p6RyhRfvMN6KqmVs9Da0LDu2SkT8OoYDQsS8PG0PvqPVz+53Nbtn6NzTO
         dD4Q==
X-Forwarded-Encrypted: i=1; AL+hErHYCaF3Bd3IYsMCdAAFUzyYI6R7vZmMNdKBgjXik8diN5NbBJb/Dd4uf+xbDJfgOBD+OaPlxzxU3wNKQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqvMnXkaUih/deFAQnZkFUzSJ829cXoDV2ix9cS1VCPaCeb9B3
	/LZQ/IHa9ViKy0QI8Mt49QHmIeRE3LHa0vUyYy2XCa3sPZRM7X7tYrCx
X-Gm-Gg: AZFdTZcI93AsoDpGuTsSaZhHSt3bujCQkmv4f+cMUCFpaLCDNmhD291oR/ziAOFAA62
	1eKXY7iBUZ2OvLM+dWSXuu7kt0/fzXx6g6mgz8JN9/X5XP9VmOC++mWm1QbGE2bkD4onglT1BZq
	GsAxhUTEygSOqHbm787oQs0znOx40hDMdLDIyWyLO235fsTiST8Nw2GwrEFyY+eh02blSPlxTof
	4NoJTWUzK9Vax7doEiCBNevw3YlqZ5a5TUmlS48NS1UbBlqBi3+rxcwSEt1553Vh+UhyIudUAp3
	OInuYEWFzggxuwFnoiSCCyN0O3ZEiqeV/+2eM1VGD9+0fro+w+EwNcsdXIilUMt2e6sMvFxFP/j
	tFfr5TI9yN/lK1pm264xHfKOOysbdWU7IRgxfZ7wU5nXUJj/btjdmwFx1dawgdrsq2QlSRKEyfS
	fmg4PpZrye4YzX8jGsBwEKbi/v5Cr4JnvfvWLJgAlSdomxf/jalsTaAZDQ49t/swMSNhRON9+ST
	PR26VlZJBDO+s7xMjLQXXkO72VhKXTt2BrY9OOZ+bTOyzMVRE9fAJDkZLHCnh2rCaPySfVbvuHE
	v1eTQI68zN/nFqMNkZUhoU2Kc/T0hX1YZzUWBB8GK3yXxSiJ+E3EYhpuE016AP50JpeYN09ZOW+
	9
X-Received: by 2002:a05:6a21:8a89:b0:424:4bd2:e1bc with SMTP id adf61e73a8af0-4282da30523mr2393709637.4.1797423305069;
        Wed, 16 Dec 2026 04:15:05 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm2560285a12.3.2026.12.16.04.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:15:04 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Yin Li <yin.li@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on DT platforms
Date: Wed, 16 Dec 2026 20:14:54 +0800
Message-Id: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com> <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com> <9edcc425-0884-49bf-8402-0f435af052d0@arm.com> <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com> <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com> <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben,

On 16/12/2026 11:26, Ben Horgan wrote:
> It would be good if there is one. I expect it's still at the
> experimenting on fpgas stage though. I am not going to impose any
> extra prerequisites for new DT bindings over what is imposed by the
> DT maintainers but I was under the impression that fpga wouldn't
> count as a real user. Please let me know if I've interpreted the
> situation correctly or not.

On the board DTS: providing the complete DTS file and merging it into
the community may be a bit difficult - it needs internal discussion
and will take some time. That is why I initially shared only the key
part of the DDR MSC node, which can be made public directly.

Yes, we are currently at the FPGA stage. We plan to base our
subsequent production kernel on the 2026 LTS kernel, which is also why
I am pushing some of the MPAM features our platform needs towards
master. If some patches are still under discussion when the chip comes
back, for example the device tree series support, we would have to
cherry-pick them from the community first for feature completeness.
But patches that have not entered master cannot have their quality
fully guaranteed, and that is not what we would like to see.

Actually, I initially assumed the DDR MSC would be a very common case:
after all, MPAM was introduced in Armv8.4 (as an optional feature),
and it is drawn in the MPAM specification's diagrams.

Thanks,
Ping
