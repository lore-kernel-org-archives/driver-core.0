Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736855;
	b=SMOhBlsRA1lK7Nc0vS6oHKUCWSCHjXknLo+ASNNHdErbStKZjV3+eR+qe5cfwsPyz5UX
	 KuaEa4z4zqxlCLJTLWaYVGKBhKGMlqWyBkGjb2BhUlFCtctc4d0T5GiRIpqtY8HcW7qUr
	 HxWUVLega1UnXF2Vaz6GjFotzov5WvGNGkZGNS5ulf4UCqEd6iy5P4nZ65h2Tw6B7efAX
	 n+dFs6Dn21tfD4mt4HN3qNcqikUpRmKutxd/141KHOmVPhyT/Fq9hgpQWSfxty9/UtoYH
	 CbjA4rF/z0V2/kUZC9fmEWR+/GIF9IxpvL042yVqQWjZOaEFsvfzuJdQ9aFMGt7iWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
	b=kTPT1j33AxmvSwePbg+YOt9WoyPYxtwtOxMfEmeyqeYvmGVsIAfOHuLqNhfMWDYqKnTs
	 pznPd1WXZEi6PdFa2nPLBwjV4cYbVrqzK/YKuNJcV7n9Ttf6h/UNdiVq+maEwcoJiWPNE
	 wGZgAbAugXcboLPqZkuJoRWbNSoWKlNftH6Zk3m1hHCcQkLpnIPq00SH5rh5aS6KE6JPt
	 3A5QLumN0x+dU2MR6mXe/Edhul14gwbp18G8DR/m0jOigUeQS2Xiyzh/7qoCrzm9+svLO
	 5H44Z8QgxoaivJZtXESSkkE9EouT7mKMWOf3HUxrQ/G5itCQVeCnm4xL3Y1Q98HGkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2005606A32F
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2005606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7badcc59so438965285a.2
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736854; x=1797341654; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=pAMbhpfYmOfRPp6Kz8Ru8DggM5BFuaxK92FJy5QPan4YrigT9F/kqTijGbL2zOQ1L8
         jczLPq9CaDuBjR95dFOZ+ZMgrJY/MBgFcGtBjNeWgTrHEW1J7IHvbhVfkovtRcb68FbQ
         s1oFRFB9CAC1C25mp8Ee9s7nuq6Pv9L2GVfNbCiDVQShVo9IvcSDDr0Pw7z1j5Y5hQcM
         YwD4HfE3oNqjzJQvYyz9anbjD9Mi9d1hIVDgBsXRPCnSSHsIGtAjuXg9aOIgrG6ZeHcL
         O8ayfzyDBrc+SFrwt8sAsi6+QM9jAW9khXxQybWuhVWIgJxXlTUChPtayZ4OVb2y3u9y
         55sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736854; x=1797341654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=NvlO96NuRN02Di+A5g10Zwdi1XZWtzEAPkYKZFUstwxezFNHh1JJQbpN5PNcNfDR86
         CHqYSlfEkT1RSfcu2ScmGG1JVIZmMxignXTzGnhB45boTLUmpTW6w+MK4CObKaZTVTlg
         Oxm2jl9iGPJU90zHw9TfyS3Ro3oUd1iDUFVSKpfr+3QsaIqX2LwTyRMwu2DplNwzywB0
         qFjZH9CCh0RiK3MDHYlnaZ0bWtjJMk/8/8/FT0MBAFBWN/Vf5wPQgRF/E6dA5hKENmpq
         6+um71UmFyOIiqm25DeY7cadV+OCl4pLTROVh186fdaapGdMdARI2N2tJQhBx+r/clfx
         QbvQ==
X-Forwarded-Encrypted: i=1; AL+hErHovzUE4uai2vuqkULS/ilrt0ujgwcRXx8ft/wbjQSJY5j50bPyI99StHajM1HU7Vh8s+GaVoXGAFDthw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9bPXgLkDV8pXW8jmkaxAzrHu8cgDzSzfWoeVdjgsHn+nwBGcOv
	pURngFvBuQLQv1DbKZTYvMLkDBsyd8wiu8fSMe3pxaSn1rsc7cTNO++Rw+kZ055jk3o=
X-Gm-Gg: AZFdTZeICrITWkRoJ1oTwIWot5hltAwAKTn74DidDb2S66or/I7sp11kcTPf7OS4ZxK
	8VEAg6RmfsIKcwGrw2irEh0C3kzUqe+hPwVNEt/TFZW9tmYiC6xxt4p+ehyVhw+STh7iDyR+Qtn
	Gk/5+3lG3a9cBuVB5beqCgTSsAgDXTagHL4+E129LM5qHbCJGTmKMAmL/x3RMMzZZiQWKHQLfEt
	b8hjxIfOkkkiYuEdnnputGjHPvX2mipdM5r4k9ac5gigfDO+TXxURvpJUJ3qyzHx1or3yCnSQBQ
	iwU92qiAQRZ4FX3eGsv1Oly3AQhbrLq5tTmPKOJQtlOAtEUuz0YjVa+PWPxl4hsW/ztC4D9peXV
	mSw8hcAu+A8B2o9PiSG46CJA4Os8yUqsw03T1PU8H9zOicA7TwcfntJnOw6g4EBDWgrwN8gZwLm
	F5UPJlO4vyMq1JU+u2EbbB9TbahiqOb73SbqikWbfVxHzWe+yasjMz+z/g3S2kxBGwHcTaTGRH/
	hZhsbisVVDeiDhosl6pbmnh/w+4Nb/uiD7wxgw0QSCpU2awTj86uBOQo3uef7vrN6XkhrPBz7lH
	IbuCynxXIGpQvLt2FZRz0l4niIPN+u3GJISD1Lfshzj/r3yJyKofIQz1Y787j+/LbiBAAL6uXoV
	pomhKzwMN
X-Received: by 2002:a05:620a:f06:b0:94a:96e:82c with SMTP id af79cd13be357-94a8267ffe7mr2137886385a.6.1796736853656;
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1181685585a.39.2026.12.08.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavKe-00000003Pjp-2KVy;
	Tue, 08 Dec 2026 09:34:12 -0400
Date: Tue, 8 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261208133412.GV1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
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
In-Reply-To: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>

On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
> > AMD has two messages to transfer the information.
> > 
> > The decrypted 'guest to host' operation to read the interface report
> > bytes itself.
> 
> Right. Which the host handles by asking the psp for the blob.
> 
> > The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> > MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> > 
> > You cannot allow any host operation under /dev/attestationX to modify
> > the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> > has.>
> > Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> > is no locking way to fix this.
> 
> It is multiple guests talking to the PSP with their own measurements
> nonces => multiple vdevices => the HV will have to do some
> locking. And if it does so, then it can lock itself out of
> get_measurements if a guest request is in flight.

It is not multiple devices, nor is it locking "in flight" it is you
cannot disturb the VM's context from the host.

The host cannot fetch measurements while a VM is running if that fetch
will cause the VM state to be mutated. Very simple statement.

Jason
