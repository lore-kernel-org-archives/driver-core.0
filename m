Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450184;
	b=d4rxXbtf0oeSoin9kvhTPWuCDXk3ttIfWDKiHPwaXMh/HI+3xnXsmTUEqzl6HiYsUZro
	 OfdBTPo/KeRtBRc/171pcciMMzXiMzERpLSHG7DHu7gZR0hHctWmtyfeAmYBOPPWUoi+9
	 ZQtO3O105TjAcUvpaSygqlO0uGQ+9V0b0n6IA6bS3hLKts2Msq0TspMaDJ/6WPP7Wp4Q/
	 rZpmihP0fn1kH696tf2MPpnt6fSq/X5M2PrxAZdMYBlJDVtp1a6zcXnlp9V3Mbbo1yFwv
	 OuhCtnfHeFHVxZhGYlVwv5ae0eK+UEQAjUTBYIH8EgAyfbcnPIOwcj2eUFuKZtnAGlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
	b=inTENqrM2SzRPxNmjfS6o4OTQLMoBDDrr4G3MxlgrF09l90q2tQg5ddUsIkV4dtXhFjD
	 79GtqGTJkYcuVQege9ynGfYqAw/fZlKrRPqx63wkPKVQaXpPjURIM2YcTyQN1/1GQAt42
	 uSkfpuVnIJXh/R/tXeYh7JdNq9TlI5jE6Cz1mVVLvQSMhUPt3MSvzZQpD9WcvM9eFT4mj
	 tBrTrPfbgdAooUroOJJWtsO434LX7UKX/oNt2rqJqlB3t8+9ZoiQORrcDKfuW0QJmVmUs
	 7Y/bOc6UhtIQQYNGV4O7EpNSEA5QYFRDciZSrJdUKJiSBdXYkVwgNCCdezCNdlzigTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TH+ZWTqv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEB8606A321
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 19:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEB8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TH+ZWTqv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso13745e9.0
        for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 11:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450182; x=1798054982; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=TH+ZWTqvrsuiyPy0DLPYeGV0+pkXeHV4HdGZ1UtE7UnvOvjd1Cs9JHOAm5SU3nvf2G
         /7ss8rFrUHSWrEdtu7tbDODqqRsvnkIV1QVjyPO4UFBeSOO0fKX7mvZz9P4g50BTwPNs
         7hWPz/0Vftgc/o4hgog4ypAStQanuKwuMV5GP64oCiYd43n+NEGDt5266oktPmRcMChS
         H2tlx9BKItDu3A+YLktj8O+JUZsiO230jtP0+P5Kbv8qPQSU7knz0w7zdVDnFptSJ02p
         I3kQ28UG6k6XH6jOvnSNY9dMmUb/DRUWe8e/ciGQBkXbtVFpWxuLDvGMfJdUGqi0JOxi
         Vz8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450182; x=1798054982;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2EjgxIX3QK3Uary96geyTiHT+FYqnndMArb8U1rlk0=;
        b=V1TCF2sFvK8b9j+Ezl8bbg0N6pHYr1kYrjh/vyeJdilkg+/IkdZXYstFESTnwdSy5E
         zC1MDh0ezjbIAaPf0wwvkU3PZt72xG6rC350w3M6aq47p9bvNaFCPdC4GGj1T81wAH9H
         dLd6casihHQDokozWsjruzelml1jbpoxxji5s1ZI+u42SkuRi952plv4KKbcBtcO2d8f
         r6PldUbX7R0H9rnfnxzSI4VxrGmuSIk/bh9ZEynnkGiHcM0W9qWXLsX6CMlAQ0yrEZXS
         LxnSmUMG7J33HXo72sPpNfAspagP7jOkN0RYcDmW09DIrpCz02w8sAG2e9hemMqf33wg
         0aqg==
X-Forwarded-Encrypted: i=1; AL+hErGtoHf8FXGYX9wOz0pT097mCuv7/Xr3wz2rfBWAauqhuyVhv7yUw3Mq6bGn9kLTaN4fLZZoee3Bek+8KQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8bkoJm/paoAlZQFnPTeBbeKrpbn2mtbaQG5IZ/aKDRAuAU0Sx
	29nLyuVLY557vrsM7PwE/salRUvqJQzprAx8fryYl7TFS+oA640vRK9bdvXowv79vqNMiJkXE3G
	qb9HM9w==
X-Gm-Gg: AZFdTZeR1zYr546hTSHN4BzDgQUX31oRqfvICQ/8L+mtWs7UwwaakLUIyd7SGMW1qyt
	MpviSbuFyxqjJzVnJNANOGTwMlmGugpH/qW6OTpQaquE9dRdEGNEzd32z/8P8+lYS0c9HosKcsc
	2HRR5BfoX274khhwdO1TuFdH8XizqIgYfEhyqSLXW5GE3XRLoOVQptJXcoyLIatXuY+Zv+QCfGy
	8E1poy60OtcvNPWTEN87goCUMYPh2VldEXI+KrvSyaWEUfbn5jTZqNVRTj7EBz22JYFJbpl5adg
	s5RsDDw0Y4rjX9XOmIvwEu0HNSHVraXNTJlpYgkA2sQRVCTrlAb9G8gJcgpSQ2TB1hndOjovY+s
	q5WGK0OEVPkiIrxv8bF/RzzwlQGpMEHFeuzKZEeXdn4oPlRNi03aRi8X3QgmKvrto1RuYpPRiqH
	LQVCWGOokMdnN9fdsd4NQXBcVIog0QP83XDznr2vI7NZJiVjhN++30brvtuse4u0YhqRMwOWvif
	9CTHNhrqRJWzwNB+PbMh9TxUEvUQBn7EYAKGLzZGpDR5gTp5x+TGjHgYWkhfGXTYc+ZTVujdNmz
	lKDiFahpFr/RY7FD9NUQOmENUrfdjyg/KkPn5gZB6WjucjYtaomHKBKunxE1n3FZQDtFDrmlarT
	KGcqtHn7q8knRin5d
X-Received: by 2002:a05:600c:a30a:b0:4bc:899:729b with SMTP id 5b1f17b1804b1-4bd9a243ff2mr22105e9.32.1797450182196;
        Wed, 16 Dec 2026 11:43:02 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm150215885e9.5.2026.12.16.11.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:43:01 -0800 (PST)
Date: Wed, 16 Dec 2026 19:42:58 +0000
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
Message-ID: <ayLpwmTtdOXym2V_@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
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
In-Reply-To: <ayLb0nMus7Nw6dHx@nvidia.com>

On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > >  	struct platform_device *pdev;
> > >  	struct device_node *np;
> > >  
> > > +	/*
> > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > +	 * standard SMMU for now.
> > > +	 */
> > > +	if (is_realm_world())
> > > +		return;
> > > +
> > 
> > This seems like the wrong place to have such checks. Shouldn't the RMM
> > or the guest bootloader enforce that and not the driver code (i.e
> > there is no handle for it and this function will return anyway in the
> > next line?)
> > 
> > For example in pKVM, pvmfw will check the DTB to reject any silly
> > configs from the untrusted host.
> 
> But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> 

By silly I mean inconsistent, if the guest can see a cmdqv, it should
be able to use it, otherwise it shouldn't be in the firmware tables.
The device tree describes the virtual topology of the guest not the
physical one, and then make the guest rely on some heuristics.

> > I'd expect that CCA to have something similar or it can attest
> > it from RSI?
> 
> That's the missing piece. RMM spec needs to define the RSI first.
> We'll have our CCA team working on this. So, until the kernel can
> attest via RSI, it has to avoid enabling the feature like this.

But that's more than just the cmdqv, if the device tree is not trusted,
what happens if the VMM adds "arm,instdata-override", or add/remove
"dma-coherent"... at some point it becomes hard to reason about the
guest correctness.

I am also curious, is there any sort of validation done on the DT/ACPI
(for virtual devices, GIC ...) in CCA?

Thanks,
Mostafa

> 
> Nicolin
