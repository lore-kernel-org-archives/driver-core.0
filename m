Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534315;
	b=nrWh+ZwJa4JbPMEZ5+FiV0tJLcHzTeBLafPH24JDIeYcUl+8Q0yc0ldQ6r8WsEaX5jZA
	 46df4DNPCAbaIDfeeeFhveM6bRdWuUIOw3HMTjgsreUme1TgMUzq+IKHYdVZed84DYV1o
	 +yu+mlXX/aLKNj11CkqhA6r75QQ4Izj6RzbOpH+sJYHiAn/Vslk3lrzWZNyufeEYW8W4P
	 ei+H9pAhVPlXszvacmv+fhKiUUSCv1S1OgPNIiMgfOijhV/DzBiCMg8ZKAqJXhPXYddHB
	 gM0RtvqPL8Hah0+sC9sKCaWQBqSAcfxAJITe8nUw7BusOQygD+OUFFPTeaKxAb1hkvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
	b=dj9RVzNwhUxLVSfEdcK3TOc3WfpZzXG5zLe3mfwkDBT/6Y9XcN9/LCa7m8EHG+1KVW8z
	 brCKMYA9d98FBqR/eywPMZH+trBg87KWS9x1mdPMEc/pDetcI1gdRHaaZFMuyZXhCfb26
	 GW77cAzjRTFkdbOMUDnXsfzWJpFWIZ5OHL1Zwcf/J7tuNqUrp9vl6AjKgojlFPFnsfyD6
	 ZgEXstrrsrtA/xEQPNTNhFV7c1cZoaUP4nxZ0zeA83r3xdHAYhA7GY2L1LIGp29wovkCB
	 2jLafyl9SbPuxAfnPQ5Dg7mE4BFTlViXFbhW+h4S0yBa2ugiaJj9JnxDpvaob68LsNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYnVGQjE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3C4606A329
	for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 19:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYnVGQjE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so2995e9.1
        for <driver-core@lists.linux.dev>; Thu, 17 Dec 2026 11:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534314; x=1798139114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=TYnVGQjEs9ZhOTEDg1QbHml+5UUULm3qrbZw4HLs0tN6lUTCz9KGSTcinLncklQl/Q
         vIEFb0JnrAiq22opDdSEepEOm5yottlZd7il0L5TGIAyU4+1agw2Y0zOWNWtV47gTOiv
         kaSDJxxlYlaK8mnZiUPbj434N/pJteLpBwfTfm3cyvJoZZw1XoQyFTXtc1QgdJuSse/Y
         5Ky9vt2XqpNR1xsZJPelf6cwKa4evzaPFSiDxgU13+Aq+wQiiezJMFPlmZHOf3G03f5v
         d/K/AhbOl6iUtTzNNlorzP7oSd0wi48PHJDcNunGU1zUIBJKsbQLrtwZvJ0cUqoeErCM
         0cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534314; x=1798139114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8EzpFKvVbZb4ZIYA8ilCSx628hhDJ1iFe9x4YMt2BE=;
        b=BChjjcxEopzjnLVUx9HXgSCaWdpMJLVFb+ctBVjlo37gqybfzenAeZwiJNuYhj8UT9
         2cCIxqUwtmLXn8FA17lTCcFf65KYbScFmzg9Qo9k1/qT1brqeWCm5876dcJsHxsHGAMc
         ynm0ibCGyux66gaBdCYN+5aPVB5v+PYx3Ffx+cPvet4b4Nq3bUgL1g7Ki89QHYBZ4j5p
         63UAWOS17vLctVHgjwJX+YO87zVw5DqVOKkDV6Rl8qF8fC1OH8j3imQNYxxINrb5Dkge
         +B91vWNFY0gq/6e6WTOKifng9c57JcMAqKQoktvLOQicPc+qQKYh28ne7pwRKNPZj1pg
         65Sg==
X-Forwarded-Encrypted: i=1; AL+hErGuWRyG1etmBkX9z+DMQm0yNcoZylYIgs9zL4cbUh1wdymCIxS6Vf3Ey2CIGUrbUHlJYPy5q7Teyw/qgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFEbKagUQS7sVa1igELLZM4gpunlRkGx+CtzuGxwi9c8wQ3hNA7
	riqR+NVZMcwK73DmvFfVps2cTwrZad8q1IJIVbnNQmMgLnReE1vobTbnh2rXL+ezqA==
X-Gm-Gg: AZFdTZf1hyxDuP4irot47ARANd/1N0jZvkti2TtsYehCpdY2jLgNNkyzYQVlLZYtuHx
	SH6Vy0IHDOMmW7TeL0r5+lbKBuvrs3D+SA4C3SVjFqQw/TgfeayHpn4ZpvDaP/Mda+YFIT5dxBg
	0lbgMavBEs9LyvRDCEjPa9f2OI2CGLjsopgSEaguhXq54G+b+521bgxvnfr04bVCrDvqUVK09uE
	RUuKwNqiG0oEm0aJ5Gtm69cBvbfRNujKMW7egdkHay8huS1LNg7qZ9aTuWy6qYY+Lw3Fr8POeQN
	R/XnY5zwmkD4m5dp8HMgJ23prUfpLmSz2OWqmQbyegw+51FLnU8DiQUPQmeiI+IIbzEQDmPm6sU
	hoZQsF2B/hvcRtFoO6ZXbVkN06LpNnYPOcEnJZaoDvWLwltVk+qxsCfoZe0OPmQpVMI9sUpeVb2
	H2sazx11+toU9/aR8i/XgWGW0o+UOCf6fM2Kxeh+tuJJJzCoynnOaVC2KTAu/T5Cf4vxhgMnonV
	EExcozwMXSwlUdrvlVMbF0vjXU5/Q8k5RXOKX7NfhW57BLdxyFpuRGwGWN5IJIzjPvB70fPG38N
	Ty+qL5sijsQeD/ameKPF0uMMWOi+NWXJ86hcRQZTNSvs4j9EDqdAAcG+TCIKqtvzTxAc6cVx1Kb
	+55mLB5OAKCgy7kBM
X-Received: by 2002:a05:600c:c088:b0:4bb:eb00:e0ea with SMTP id 5b1f17b1804b1-4bda485b11amr12995e9.22.1797534313247;
        Thu, 17 Dec 2026 11:05:13 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm222199055e9.0.2026.12.17.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:05:12 -0800 (PST)
Date: Thu, 17 Dec 2026 19:05:08 +0000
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
Message-ID: <ayQyZGV5zezIJVAy@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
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
In-Reply-To: <ayQbBpmBdgxUoymV@nvidia.com>

On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 11:34:26AM +0000, Mostafa Saleh wrote:
> > I agree the VMM is not trusted, but the FW must be trusted by the
> > guest kernel along with the tables it provides.
> > 
> > In normal KVM, that's not a problem as the VMM can corrupt the guest
> > in many ways as it can access its memory. For CoCo, the model is
> > different as the VMM is not trusted, the hypervisor/guest bootloader
> > have to be involved.
> 
> I agree on the your point at VMM.
> 
> But one can argue that FW (e.g. DTB) is supposed to describe the
> HW accurately, as it's not a "config" to turn on and off certain
> features. And the realm SMMU on NVIDIA chip does support CMDQV.
> So, such a FW describing CMDQV is accurate.

No, this is not about config vs HW, this is virtualization. The
hypervisor provides a virtual platform (with device passthrough in
some cases) and the HW description presented must match it, that
includes IPA, virtual SID, GSIs and interrupt controller, supported
features, CPU topology, etc... and many of those have nothing to do
with the real HW.

For example, KVM hides many CPU features from the VM, or vfio-pci
will trap and emulate the config space (vfio_pci_config.c) for the
guest and it hides many capabilities (/* not yet */) as PASID, instead
of the guest figuring out it is being virtualized and ignoring it
from the PCI driver code.

> 
> Instead, it's kernel's job to attest the HW. Since kernel hasn't
> got a way to attest it via RSI, disabling it in the runtime is a
> reasonable way.
> 
> > But the DSDT is still generated by FW or the VMM in that case, no?
> > 
> > And again this is beyond the cmdqv, will RSI provide a validation
> > for each firmware property the driver consumes (as
> > "arm,instdata-override")?
> 
> It's not really "beyond" because they are very different:
> 
> "arm,instdata-override" would end up in the STE in the IPA space
> where RMM has the full access so RMM can validate it.

But how would the RMM deal with that, would it ignore the guest or
throw an error? Anyway, this was just an example, there is still
dma-coherent or in the future other bindings can be added that alter
driver HW config, and in that case the RMM might not be aware of it.

> 
> CMDQV's MMIO range would not be attested by the RMM since we are
> missing the corresponding RSI. And it would be wrong that kernel
> carries on with it staying in the shared space. And RMM wouldn't
> validate either after that.
> 
> > We have to assume the firmware description is trusted, otherwise,
> 
> Robin's remarks on rejecting RMR in realm suggests differently.
> 

Robin says that the RMR is a firmware bug and should be rejected
loudly which is different from assuming what features the RMM have
based on is_realm_world().

Thanks,
Mostafa

> > we will need to add such defensive checks everywhere which breaks
> > the point of virtualization.
> 
> I think that check is needed where FW could open a path that the
> RMM can't see.
> 
> Thanks
> Nicolin
