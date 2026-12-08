Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739212;
	b=xQVW42RiJb3n8Lymg072F9nNm3eK50WLiS2GHU1Dr73bA/9e+SXrLn/aKBr6IRq/sYV+
	 bnrK4Rd1oizNVdczUHSnGPV8stWkInuB7P059qrmHTAF2XgbMXOmfKS4FVwDyZmuUeOKl
	 Z3mu1lrWSubrzjI+/1blaeMm3uddfo64U+FgYIsN7Ire2wZxl+4TvhCpH2tSQ2+Uzs3gf
	 NGTp4RfSIwyCepYyl3BO0jRl5/oXIsUZRMoEm9MOmkh2O0dPyQAw2ff80XpNMJucCKtk0
	 80d+N+fK0Q8eitwAD89TWSLPEuomDAlKN9sYc+JOsXecoY0v2mdZ04g4g+HGmQbNYPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
	b=qIvEc79TFH9PUdUSBfu+oDOknVwKMF17flMWmRi4/6VdREMFfagF8AReNIz8kvfluc2+
	 LzFBlnvpHNQKL3is+9FRhLHCVgtPfccV1ehw7LtPKw8EmntQJyPwKABSSnF6FHteI2UW3
	 Wjdz5J1vxQQJ84spUVtH0dwamtJH5CI7T+JQjdoss2t7yrtoB98rEI6KlZbBLKObok9hW
	 1CzjCwS5/HTVZ91uRs08BGCYzxmWe72EHthj5+IsaTeUdWJHjRgdKSS3D+ilTgPZj6VL4
	 H51XjGKsabD+JE9JR7bGaT4gAJKKgiv+804gjj16XPsE6Lwrl3epaIbMfbuqyYwlNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QLtIqYV8;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A661606A68C
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 14:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A661606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QLtIqYV8
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92125687442so49758726d6.2
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 06:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796739211; x=1797344011; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
        b=QLtIqYV8R45KhpmBJEJi02sRWG29FcniT2gPmR75gQS/VihTsi3pfI3ytjRtdaI3+b
         07viqCL4ZsUip2HI3cGZXAkmhjtQ70gybmkgLuZJySMEUXtxw2PqPys0JzwUsVru70uf
         YU6Jzk/R9vAileJMBxQRyXalMRtGp8MThAZ8E7QyK9n6oNfsGE+0MHzJm+GdDrf9uVSG
         BufbXaqIeggN7VsrBgWfEt7/otAKgTnRxoEGgEcoGiBLAENXrM6FM4v8hW2+ub6Pvn7D
         u8MAbZU+AZyVxX8lrxlzmW3xIntCeglu9/Ra7bVLks4R4GdJFyK3qVwSAgaQ6FYWGijD
         ZcSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739211; x=1797344011;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zZzrDc3KdvVyyGoYOAKnR3mHy6sIuXjyDAUiRd0kow=;
        b=Nkc+f3+DWl5D8TUcjMOrJLJ1C8dKrgo7WOOHYjsl8HbVRrsNfpc4OJnDNQiILksQrS
         V0AqZOCXIa9EohZwzk5SD/FiR5ABiR1xA0gWMzLKAYkyVsWvNYD/i+oBcq3l0tzFgzNA
         lTrrJ5al33GbcRY3bPzUd5xzXpWRUQue9ToXevytjFikf9cyNYZfW4ObLN+hEy5qJPHr
         Jp4PhT8jQzA7XiZnKhZgg16jKpFYpkgBCbDWKQNTc2+3gFVgWa3CimJP6lEW5D3nqi1Q
         EUX2WD53gph0GS9HHOOqumGUXuX8xe3uop4v2PSqWi6shPHX/cZHfGeumGGnP3xiF+l5
         xIVA==
X-Forwarded-Encrypted: i=1; AL+hErHoW+wWansVH5KuEx9ST1brHKscB4xeCO8nDpsWVFF5YxX1iCjT0GeFnH/iybjmG39EkKgN3DOY+S/sOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEa0Vt+tekfSvazrxwSVLDukS0W4m9xZXzPZosxsLq2P9NLbG+b
	RHjeNWPbyRI2Tt3fhfRfIordI9gChXTivL2rzzYuNZnw0Xu6iqyxlTY5tL0FrG0SUig=
X-Gm-Gg: AZFdTZfDUpCG9F6+QveKsVlqp8gm/1uSQ8HwCwwhxTwOvNEQ7b/yz9n7SXDdCIO4wgt
	kgSUyGu2l37L1quaM46HDraCTDcrSOvkHIyWNdO+ux5Tfo8YNqn+d6yVh/SkQ8Ia/3sNnUxh7R1
	92m//3r81HqLBhwopiQDD/Ba2+iG0EbordKwVZUsHgj/d85yzIWqTjwl/RFVN9NPnkff8FfxQez
	5kpuKGNpoqRevducPUGFTkVXzkrLyoy3t0WQCXy5kdhFOicdSJe/UeZKE+dx+7yQ6UpPomRjQvh
	pEOY1q7Okj35CNZT7haV/Kl5T5OVhDQqL4dzUbJKX8fOHmr/ykjB7MFjIe+k2wXAaC2e9GXkCvg
	CR+V32UGDY+tFVVxyb83FoBssUcCos/GKKMbjcqxg2HMZI5L3yOuEmZps8SqZjc60jbjOlxGccI
	K1ZZD6gDWC0VuBASohw73ge7AVglGhi3+7mRxfVJju69GHOOz3im2UMqMfqT8PAXnuc88LMJacJ
	sLih1sUnGFO6RG5cOawliVKQUVGByncjArmeuN9ZJABNHdvNClfMReloF6PPPpRu/OzTHRuysOg
	zqHsYVHsLeq956MZmP9rja88pq2J1URlsABQ0OzIEyuKETYrEswKgO1Pt/Ri68lTNRk35A+LN0i
	pE4OGUE4H
X-Received: by 2002:a05:6214:1d2c:b0:91f:808:3ca3 with SMTP id 6a1803df08f44-921e23b8395mr213859086d6.1.1796739211340;
        Tue, 08 Dec 2026 06:13:31 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm115132816d6.6.2026.12.08.06.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:13:30 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavwg-00000003Wwp-0o86;
	Tue, 08 Dec 2026 10:13:30 -0400
Date: Tue, 8 Dec 2026 10:13:30 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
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
Message-ID: <20261208141330.GX1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 01:54:31PM +0000, Reshetova, Elena wrote:
> > But, the main issue is the above API split. Either you make
> > /dev/attestationX properly independent from the VM, or you disable its
> > functions when a VM starts to prevent corruption. You have to pick one
> > or the other.
> > 
> > Given the triviality, I think everyone should do the first option so
> > we have nice sensible APIs.
> 
> I think I will have to do option 2 anyhow since once I move
> measurement

So you want to block host audit? That seems like the worst option and
TDX will be deficient compared to other arches..

> digest to be provided to a VM per TDI with VM provided nonce, I have to
> bind this mapping in TDX Module. And once I have this binding, it does
> not matter that the interface host uses to request measurements is
> the same,

The binding should be established directly:

1) host creates a pdevice object representing the PCI function and the
   SPDM session

2) VMM creates a vdevice objected based on the pdevice from #1 and
   associated it with a specific VM

3) guest through VMM requests a measurement. VMM translates this to a
   vdevice and triggers a measurement update for a vdevice. TDX module
   knows exactly what VM, vdevice, and pdevice to use from #2 and
   updates that vdevice's digetsts.

   Since it is all tied together with secure information in the TDX
   module the digest always reflect a legitimate fetch for that
   pdevice, for that vdevice.

4) guest requests digests for the vdevice through a secure channel
   and verifies they match what the VMM returned

5) host requests measurements on the *pdevice* and no digests are updated

It is logical and doesn't comingle things that are unrelated.

> digest is only going to be updated if VM asks for this measurement
> (per measurement provided nonce).

There is host provided measurement nonce too.

> I also find this option stronger/cleaner since it does not rely on
> host indicating the source of the requestor (host vs. VM) but on TSM
> knowing for sure who requested this and what action should be done.

How does the TSM know anything without being told by the host?

I don't think there is a strength issue.

Jason
