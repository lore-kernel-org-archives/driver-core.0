Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507279;
	b=Ss8mbbC8oGsF1xd87Z/9KfxZjKXRqpej7FkHKW/FJSKkE86XXKsQTydFPU+10JH/lZAh
	 VGqaaYN1ZKL1pXrYR18JAbH0DOeh8WRzADc59hw9XgwIi+pBfuszHN37WUxlFe5y+cusU
	 cvb9DuhH4KT18VYq0E3jXwfBovMNkSEM743xXiLO1MBfN7//FPUbrIEDLSqU3DiDU0NUl
	 2utSDCo3nNF0k03kmIaYIe5XGVHusEMq5AH4V/RtRMSsJpT3DxnxAyNTiptXjh4n7tDvR
	 v4dQ6dxtU4BD0LUUwtRql9J+e4n7E4bKC9hcUasTov7UzCXPw+XtzgnE8oHr+lz6lvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
	b=IJz38RdfNz4oiECvsjWXBCex1Ee30gR17zjRO7+NvCIqmalbAg7cvvQO+qaRHtI4auta
	 R2+wg7SYpud3nzFSzNNsb14Xpknk3IacmvwZEuwoAO3vgupaBMOfKyuN8jsGZJVqzNABq
	 cLwp6TIt1Gj/UAgJZhgL6fN64sQmyS72tMrHQqEc5rV0CjQfhv6JJFvby8r/gj7Sw85Xb
	 6wTqT507zXdJ0XUp07tonZKbvL0lpkJuSQI2kkegtQww43BLkguGBf9IWAzuIvgce/eC6
	 DfWLkMV7852IBqH1kIMDDzFu2XOox6tvwyx1iPdV1aWGOZ9sMB/VZV5oeNgi1QEA77Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H5JPyHMM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A3F606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 11:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A3F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H5JPyHMM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a018493d57so52155e9.0
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 03:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797507277; x=1798112077; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=H5JPyHMM8XjuOfXDgHPl3mzdEwYheIE7PHgcaZQsz+QzpOA9Csft2u19LOtgm9CEAN
         0jdGY3AHTar830+/eX/Zxqbm3uvY1LkcJUBBwguT8MTnGS4aNWj4NojR8mkqNQHHdklu
         KXZkzXBHWj3pOC+xWeFKgG8S8w8yIO6m4AmSB+srUVnwXXAP8j5WDAVJ+yvfFGGGvP1U
         4hcoibsFIWPdwyOF+k7oWD12g51uC8dJvHPlgGm/W790I/1slxHWRPQS12g/5BlLL76c
         +OYyVQ02G2B5rCzqfAoaWPTC8/6E7GwOTW+pZVxdacFPQh8BrL1fWC1E5waCz/jk8TGv
         56yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507277; x=1798112077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYSbYOq/knn8D3KpcizNaNrEnMRaWMXcxVcGDfVl3No=;
        b=bs50fFs1IRqgBwROlsECZ08gLpmWzSJ65Z1ZcNCpux7IzCXpLGcQ/wVI9rpZyYS7PQ
         naLFsmD1XTxH3gMX3uWu1+UNu2qb9fqectsLMoLQPwNkUlM2b+U5F05w8M1oDkF6O/md
         g4cUSjcaOLDQihuMietTkpN379+abPr97XrdHwNT4oeCUtIWwMoJkDxQjWSxmjT7MMpu
         XlHsUZdhh26iugV6ikUjCLhVZvOihooXy9uGlDD4bu/r3Dro+h8l3piMhc4PWXDlNh+K
         c2/bdTbeQ54rDA0FZjp2jy2/DW8iNOxfSTIWKjIm2DjMLBkcF3I0Lv3EJNyUZDtgAnCR
         L4Ng==
X-Forwarded-Encrypted: i=1; AL+hErGgiQgeavCYPPkw8F4IssC2U916CPrmPh2MXlPTLM3EdyGsZufy+jiYa33H4WZaK/muGi8QD6Epo6yngQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGgKeaFvfXfyY7OXYrM+ulGqJP54lNSFo2G4YQMHYyDejxxVJ30
	w4Td6yknvFzUHx86UjKAAftroJUmwl3c33sP4gRAkaRdhF6RulfS0TQUY6IRvAoPTQ==
X-Gm-Gg: AZFdTZeVOqxLnI91bzJywJ2bk6+fGaKo2Lh+5nzDQdJZGr9ddHB3GKHRRs1CiaF2iO2
	L4+cVKycnswHW7+WhY/6jGeVntEqJU55WX+RyPBJB3rbNjDNKS93IhURDX7NqlfS4Q9apIMMe5r
	rHdqHfi0hptdJUBBjOK20kcSl/qyl/RFEJAPs9xPgaduzRhH879l0ZZnh6C9uFnhjs7gzCq43k5
	4FiESAe1JG/U9vO8E5CBVCMGbv6bh3aDfl5TDCyzDA7BOqi5fsDsh7qfbEHGLl29DbqdkDPGGJM
	KbLvt69eWZJ5hP1y5qN1mgXLXxqaKw992O+lW44jiQIg32csuoHW7TTTiKvjrUOzG2xLiJ7baVM
	mhv4ajFGvDuwJ+GBSyD+Dp64kHbKc2EqBLVsqyOaEiHkRnpXfghoGfUl3KT8WwaagTW99gg9zN8
	6vHkj1qbZ56+nIm4MT+PW1rT9at/iY8tnjbU67lNY0Y3Lpf67kORMXwGXH2TWRhKlvQ7F/uwg+h
	vEqgsvMi5hWA4JQr1pOG+GfTlK89uPlm68WtD4ZBKJ180spUdkRfccKW3SHWcgIFAQxr5OLTn6W
	tcHr1Ofu1iuCLHMT18GZMewZKmzI6dvU/Nk8AuJtSRowxsyAziy6BC9FrcHnB5TaRM/wQsIk2ky
	rFLYhNwo07pYFNj1y
X-Received: by 2002:a05:600c:620b:b0:4bd:8010:3945 with SMTP id 5b1f17b1804b1-4bd9eae1594mr190325e9.29.1797507276894;
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm3780054f8f.21.2026.12.17.03.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:34:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:34:26 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayPIwqfWpLVZYClX@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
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
In-Reply-To: <ayMLTHgvf+ujUe3h@nvidia.com>

On Wed, Dec 16, 2026 at 02:06:04PM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 07:42:58PM +0000, Mostafa Saleh wrote:
> > On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> > > On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > > > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > > > >  	struct platform_device *pdev;
> > > > >  	struct device_node *np;
> > > > >  
> > > > > +	/*
> > > > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > > > +	 * standard SMMU for now.
> > > > > +	 */
> > > > > +	if (is_realm_world())
> > > > > +		return;
> > > > > +
> > > > 
> > > > This seems like the wrong place to have such checks. Shouldn't the RMM
> > > > or the guest bootloader enforce that and not the driver code (i.e
> > > > there is no handle for it and this function will return anyway in the
> > > > next line?)
> > > > 
> > > > For example in pKVM, pvmfw will check the DTB to reject any silly
> > > > configs from the untrusted host.
> > > 
> > > But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> > > both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> > > 
> > 
> > By silly I mean inconsistent, if the guest can see a cmdqv, it should
> > be able to use it, otherwise it shouldn't be in the firmware tables.
> > The device tree describes the virtual topology of the guest not the
> > physical one, and then make the guest rely on some heuristics.
> 
> Kernel cannot control VMM, thus shouldn't assume VMM won't do that.

I agree the VMM is not trusted, but the FW must be trusted by the
guest kernel along with the tables it provides.

In normal KVM, that's not a problem as the VMM can corrupt the guest
in many ways as it can access its memory. For CoCo, the model is
different as the VMM is not trusted, the hypervisor/guest bootloader
have to be involved.

> 
> > > > I'd expect that CCA to have something similar or it can attest
> > > > it from RSI?
> > > 
> > > That's the missing piece. RMM spec needs to define the RSI first.
> > > We'll have our CCA team working on this. So, until the kernel can
> > > attest via RSI, it has to avoid enabling the feature like this.
> > 
> > But that's more than just the cmdqv, if the device tree is not trusted,
> > what happens if the VMM adds "arm,instdata-override", or add/remove
> > "dma-coherent"... at some point it becomes hard to reason about the
> > guest correctness.
> > 
> > I am also curious, is there any sort of validation done on the DT/ACPI
> > (for virtual devices, GIC ...) in CCA?
> 
> RMM validates a given IPA window for a vSMMU. So, anything related
> to the vSMMU, so long as it's within that window (e.g. IDR values),
> can be validated by RMM. But CMDQV lives outside the window.
> 
> And note that, in ACPI world, SMMU is described by IORT that has no
> trace of CMDQV at all. Instead, CMDQV is described by DSDT. And the
> kernel probes CMDQV unconditionally (in acpi_smmu_iort_probe_model)
> as there is no way to tell from the SMMU properties in IORT whether
> CMDQV is supported or not.
> 
> Once RMM spec supports CMDQV, kernel can add RSI validation in the
> CMDQV driver and drop that gate accordingly.

But the DSDT is still generated by FW or the VMM in that case, no?

And again this is beyond the cmdqv, will RSI provide a validation
for each firmware property the driver consumes (as
"arm,instdata-override")?
We have to assume the firmware description is trusted, otherwise,
we will need to add such defensive checks everywhere which breaks
the point of virtualization.

Thanks,
Mostafa

> 
> Thanks
> Nicolin
