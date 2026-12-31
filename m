Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723788;
	b=4uJ0bfL1esnzceF5x5HYT+YJngCJ/KPGQjqnJRPzyvMPOBVX6s8BjmWeuVX+lBFf6HO8
	 lbvyFRSTqSQGMOdnNm3wB1xZTnoVez21TEhHoFBJWYm1jhKXJCRFF3xT4Z3snMtkxN56k
	 HiJ+uanMYTZ+RqoajxjNQzHGtJffu9HHjtPFe/9n8yIW9wOeGt2BABR0IFZDvtXDF4A6B
	 nCkXy/JDOTIuUpI+pkqfVokW6tGi+a2y81XqpVmHzb5y4QtK0k7r6CZDgVnHrvv+Jibs5
	 F2EW2d+AcJlPWQmsBBZhzzjIGsqtnev585DsYReSZQAwn8dM3SB9tZyxnRold0owneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723788;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Yp3oFhRUuMxI2TkHAu8XtOBWK9ONvm2y2We1Rk5QTw0=;
	b=jY/P9cCZjzzUfWcScrWS6OaLV3r1V4Rtk1NaFPGS7KIS/U7vw1FOisKDbLRpR+f6KLsU
	 0tYuRdM5KRw2u7zXQxNU3zwrrYdslQpAeoUzY98MuV8CFTL6PmTQ1y/N+D8J4aXK2uPyN
	 781+cJMIDXXlWtsM3CjO/LdwaKcQ7d1+e2G2m3pUURnKok3eZNLodok4aUMQQTwSe3M9t
	 vubNI8ytKJehYMidqbTYvs2cYzYCoj5w7Og7GWOkr4M9oaiyirZEwsasn//BiWvce+lUb
	 6HMD4dG+Qj3HrWCxTubPZbfnIkvnkJKZAxV8PuNZGWUpQWU8fZe3IqC1LEBwtlnS/pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N2r0hqek;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93360606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 13:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93360606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N2r0hqek
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E814B497;
	Thu, 31 Dec 2026 05:29:43 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 827F43F85F;
	Thu, 31 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798723786; bh=Get2deloRMsCh7yS+K6oPir4kaG0Gk29/c3mQUGZZBU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N2r0hqekCesTSVs06QE90Jj2RW7sthR2t2jolA7KBrecFK+Ifxx7/2M/Ll6IhELUx
	 mRpG/Htrujtqw0XpSPeCZqtYORHPdrCnXYj0NXHrMoYBiI3VznhqVsVmpDg2AqmJkr
	 wI9EkxuUtDSECudb5+2MaZOKVjFgpIBh9TMZKGe0=
Message-ID: <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
Date: Thu, 31 Dec 2026 13:29:40 +0000
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, reinette.chatre@intel.com, fenghuay@nvidia.com,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, corbet@lwn.net, ruanjinjie@huawei.com,
 driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
 <azVjdRdFjqLpoUVm@ashevche-desk.local>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <azVjdRdFjqLpoUVm@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Andy,

On 30/12/2026 20:03, Andy Shevchenko wrote:
> On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
>> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
>> the per-CPU allocation both when probe fails after
>> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
>> runtime while the platform driver remains bound.
>>
>> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
>> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
>> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().
> 
> Can somebody explain why do we need this revert? Wouldn't be better to follow
> the used pattern and add respective cleanup calls?

You mean just keep the alloc_per_cpu() and add the required free_percpu()? Certainly doable but I don't know whether it
is better.
> 
> Using devm_*() and cleaning it explicitly should be well justified. Is the
> driver already using other devm_*() calls?

devm_kzalloc() is used in at probe in do_mpam_msc_drv_probe() to allocate the struct mpam_msc. This allocation last for
the whole usable lifetime of the driver. The complication is that the driver can become unusable until reboot as the
result of an MPAM error (e.g. an MPAM error interrupt or a communication failure with the MPAM firmware). As this isn't
a probe failure or detach the cleanup on MPAM error needs to be explicit. On MPAM error, mpam_disable() is scheduled the
msc are added to a garbage list in mpam_msc_destroy() and then free'd with devm_free() in free_garbage(). The garbage
handling avoids multiple waits for the srcu grace period. (The synchronize_srcu() in mpam_msc_destroy() is a mistake and
I will remove it shortly.) This error handling strategy is more complicated then I'd like so if you have any suggestions
on how to do it better they would be very welcome. Perhaps I could look into calling platform_unregister_driver() on
MPAM error.

Anyhow, for the moment do you think it is best to stick with alloc_per_cpu() or it is worth reinstating devm_free_per_cpu()?

> 

Thanks,

Ben
