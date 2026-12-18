Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588327;
	b=fSU5I9ht3up2GU2fRTH6lL1KAoDsjnfbSCXMsU1eglXaZWhiY3/+bg8M/qwq54DxDKFY
	 vkUlYQO2jLWTd6gbbDYP7IHOR5YxAoNTbiWc0CZhngJ/EfO+5Hp5ZO1fok6E26GbD+ISQ
	 Fxzn9aZmX3cGA8jG5B+Jp/wKCF3SwnNV2PgtbbxMT+6JUkZ3aB/zMg9IZDLiG+x0CIR5T
	 9V6jAZfhsJ3C6SVVRAt54ev9sDhdCAWcG20UNIgIUypMA44y8bXBaxtzm0GAjVirPZRFh
	 jyEpccEOlVAI2dS+lsn/71kQUYy8G2egbG9qhA/VLGztho8v7p5l1GpcUV/QBgLpFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
	b=QYpauhpkYV4TM2gUOmyOzOrDzaO5rmShlKhE3Pe8qod3TAjxB/j3WuCd82jeo4GEaIGf
	 IagYRyTi0CVmIJfWD9nz9oROh7jq78xz6Ec0CsEYsoZvC/KWGkid3gnOCymAPYn5XZC6z
	 zjpAKDiHuzKnGLqZIfA3qaDGt3viWkU6MBBJFOGxfmDo3a+o8vnrNCf7nZ3RqxEl4YmZ5
	 5HT0Td6i17fjDHJMAcHsVqztkW4PUPAdNfXh8yxmJhEWIKz2VCs/N9upXQyRbDG741BSL
	 AK9tJfNX0+Lv61ZdM6jh7TgvTin67iTkOXQyR3+JJEIphusVhUE7swCJR2YJGj7zrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U47Z7PIg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE0606A32F
	for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 10:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEE0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U47Z7PIg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso39145e9.1
        for <driver-core@lists.linux.dev>; Fri, 18 Dec 2026 02:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797588325; x=1798193125; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=U47Z7PIgUymPfk76cFeumPi07CgYrbSfw74AUsCPjdvR2J9uXYjyX9PdCOldPEuiuS
         GWWuycp3XJtlogekNBg1I5pTmLIqfE3Mz+vQmUjZlEl4Q3puInhT2jkaD5jj5okVAiGV
         jhJvrFkNA3GBv1zZpMbEGplWXhishOoN3Bx/QLpYy802z2bZKay6m4HQGQbvlqLeuD9b
         VbDg3tOQmf7mQ5ZUCSFVqSVwJqyMioO5Rfu+vMhMXtQsST6e8oVlBA+25SFbjlgWFFDw
         OhoarhRwpVhFF9mRpuaaxkWJBwQYFkVZVEzD+fhKZ2pMkiIQ8dPmmz9iMAen3nufI1Gd
         Y5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588325; x=1798193125;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6qL8zlBpuN4QnRWK99oRNmBMbxlMTUVBF3CeF73qjg=;
        b=rgiNlCw931MWwhbqCOLtozvL9k0CcE9/eAKXojuVHr/JSRK8UHwAD6YF6siArFPHpI
         jChnGNSGMhL1MH06MUHTEvQCpjlr3WRaHAXO+NlRZzy62Nsj3hfmNVNRbIC9pqzseC/A
         CSMZRcSe/0MXdMqz2IH7a0LM4kSc2KQXvmz54SVRYsauf1Dlg3MY/IhqCpKW9RxnCp2g
         hJhpprYrOwxMrDIcqdOsvn0TGS0Xs7aa+GXV0I12kmHpZ+enKnuhHorTu+tQam+so2GU
         0FNaD/W+ZMOoeYgB1c8YTf01eF8wLwFtlgWTgkEOkdMIAKRpk++4ohVliqUcsvr4M5hd
         NsoA==
X-Forwarded-Encrypted: i=1; AL+hErEnpyLwWtH9ZfhXr+nTYilnjFHTuHotiqfUaHZo10QVpUCJkRRmdtT//O1LOGVLmWmFPtP2yynxUgYGXQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGMHUZ9+DlRgvzNcmWzANHN+FQNmTo8KoN9zWw/A8TQL3VdQEIM
	mx80dV+pl5yB7u24Eg/8ZEwz8rBks2NVAr6YGAVNmDjwHLByv98SdP8zPxl/i2Uqcg==
X-Gm-Gg: AZFdTZcc+/NjDcvlUsgmtv7nCfjK4mVsEns1od+OtKvvYHshRkujystP6ckYr3eL+US
	CTdWBukonLjQDFY1nWfAL6TD6PKLgRUxaNOnxaCC+e9Rs9J6D753OuxK/1RDQuzqfzoKE49kUKE
	2MrB/6NqYMGDLh0kks5bstMI4P6Xr204qNmjXSYn4a+lszI6cZ0iSmsVWsgEsJR60XqdKntpSMo
	Cb+nakRqJmz+GBuLzSSC+bMX1wLtSMUNSofMrYUeXP6nfeLgghizKdwN05zJDODOAGTd+KhjSzB
	yiElDbLc5+Vf6/H2GyN12A5XCJvVEbwP2+7L5f5lScvbdFXel7OHUFBZcfvbIsZkRY4IhaD0aqZ
	OvN5dYvR932XKzKhhjYt0SnOTkXnPQIsGplbLtl8fSjuWHkLTFyBbN8sjXryHpGaDOekowflrGh
	vZldbkZqWiy7Xcg8qRZDTmuPWOf3s32zT3bYwV3ePZNg3FGXrY61NSN4ZvftacfOr/dAqvIWnRd
	jhy8OIyU1pQYtCxFLqMz0+mafP0Rti3+OP5JO/qHJoTtwzWE/DTp1YCDieCsf7K+jCirF6JMeqm
	HEN5AoItjtbu+GyBz8hLNitCDZYrsShz5RMIHXgOVE3uMn7hqDAEBeyVTy+APauOZ8Xi5wGqOgC
	2pks9sCYDFiSlYoms
X-Received: by 2002:a7b:c3d1:0:b0:4bd:9314:c9ce with SMTP id 5b1f17b1804b1-4bda4736efcmr207625e9.21.1797588324266;
        Fri, 18 Dec 2026 02:05:24 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm277918495e9.11.2026.12.18.02.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:05:23 -0800 (PST)
Date: Fri, 18 Dec 2026 10:05:19 +0000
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
Message-ID: <ayUFX1F4groYVl2k@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
 <ayQyZGV5zezIJVAy@google.com>
 <ayRACzgxSzcBSYUi@nvidia.com>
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
In-Reply-To: <ayRACzgxSzcBSYUi@nvidia.com>

On Thu, Dec 17, 2026 at 12:03:23PM -0800, Nicolin Chen wrote:
> On Thu, Dec 17, 2026 at 07:05:08PM +0000, Mostafa Saleh wrote:
> > On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> > > But one can argue that FW (e.g. DTB) is supposed to describe the
> > > HW accurately, as it's not a "config" to turn on and off certain
> > > features. And the realm SMMU on NVIDIA chip does support CMDQV.
> > > So, such a FW describing CMDQV is accurate.
> > 
> > No, this is not about config vs HW, this is virtualization. The
> > hypervisor provides a virtual platform (with device passthrough in
> > some cases) and the HW description presented must match it, that
> > includes IPA, virtual SID, GSIs and interrupt controller, supported
> > features, CPU topology, etc... and many of those have nothing to do
> > with the real HW.
> 
> Again. The "HW description" is written by VMM. Neither kernel nor
> RMM could control. Letting it probe in the guest kernel does not
> sound safe per CC standard. So, kernel must do something about it.

We both agree that the VMM is not trusted, my argument is that this is
not the kernel's problem and the CoCo environment should ensure the
guest gets a correct view of the virtual topology, for example in pKVM
the guest bootloader (pvmfw) does that, it santizes the device tree
before booting the guest, and any kind of attestation is also done
there and not in Linux drivers.

Linux is not written in a way (and it can't be) to defend against a
malicious device tree/ACPI table, who knows what kind of bizarre
configuration the VMM can create or lead to probing of other features
or devices opening up a massive attack surface in the guest.

Also the /chosen node is in the device tree, which controls a lot of
the kernel policy.

> 
> > For example, KVM hides many CPU features from the VM, or vfio-pci
> > will trap and emulate the config space (vfio_pci_config.c) for the
> > guest and it hides many capabilities (/* not yet */) as PASID, instead
> > of the guest figuring out it is being virtualized and ignoring it
> > from the PCI driver code.
> 
> Both of the examples hide a feature in the device's own registers,
> not in a firmware table. On the other hand, CMDQV isn't detectable
> via any VSMMU register.
> 

This is not about the mechanism, there are not many upstream examples
for the device tree due to the weak support for VFIO-platform. But the
same argument holds: The guest sees the virtual topology and not the
physical one.

Checks as is_realm_world() and arm_smccc_hypervisor_has_uuid() shouldn't
be abused by the guest drivers but this up to Will and Robin decide.

Thanks,
Mostafa

> > > "arm,instdata-override" would end up in the STE in the IPA space
> > > where RMM has the full access so RMM can validate it.
> > 
> > But how would the RMM deal with that, would it ignore the guest or
> > throw an error?
> 
> RMM can and should abort the STE in such case.
> 
> > Anyway, this was just an example, there is still
> > dma-coherent or in the future other bindings can be added that alter
> > driver HW config, and in that case the RMM might not be aware of it.
> 
> And we should be careful with those. Otherwise, how can we ensure
> the CC VM is safe?
> 
> > > CMDQV's MMIO range would not be attested by the RMM since we are
> > > missing the corresponding RSI. And it would be wrong that kernel
> > > carries on with it staying in the shared space. And RMM wouldn't
> > > validate either after that.
> > > 
> > > > We have to assume the firmware description is trusted, otherwise,
> > > 
> > > Robin's remarks on rejecting RMR in realm suggests differently.
> > > 
> > 
> > Robin says that the RMR is a firmware bug and should be rejected
> > loudly which is different from assuming what features the RMM have
> > based on is_realm_world().
> 
> It's not an assumption. But I think you made a good point: maybe
> we should put a rejection instead of a silent skip.
> 
> Thanks
> Nicolin
