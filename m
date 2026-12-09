Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821233;
	b=aChN0U/JUS4bvMdEl0T62RAE2Fs/1KKEqdHE3kEN4HPKjzBeBi3EpqQwCbWCnE5zChG1
	 USVzppsR3Kc1dxveCuW7YeJMxB2A+SpbYJuwh32Z2YBEhYPiWielQhwq46UiStWc+wxXP
	 vR57DRirlkXsrjo6aoLQ9O2cdw8WOyFwnd+TMQjwtY8bp7D5V168sl0rE/fif5/QmzIW7
	 XX2qMooAoQke6WliRbREc/V904L/mpulJg1QWHd2NbZ9aXd6GObipFOlT/+NHFBGPykTg
	 rLJPR7+8vHRkejhoadUGJr6old+EFqhaCque2vf1iBta95KPHBoEvRoWfBYzeQw10Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
	b=rUVIgy04PHmN3ksaCsmzBZLzUB98aC80usSHH3W981UN3Wh3h7qALuAT5Q4LACd6tANq
	 zmsC0UVc9oh0roD0zgxEU1gtavoTzMXlU1v4LASMWVun8YMIZ7E9T+OWuYAnj5+6eJ4os
	 E2k2YO1TidsTUpOK0fz9MoPOhBg/OZkGKw4i32UGQRIWGPhAY2wV+ykSw5YDkGSKi/i+O
	 zeExkkyOGmxwyhts9LoIwYWAwSXLQ/yX5/gogZVRllMMXjCRfwh7guIzo2bC0GfBZWZXT
	 m3jNl7XJXbgvskO02dfsk3wYKzk/1DFi0G3UOsFjHfunYmWZyKgHIjXZWQrJzxwo5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="HL/pE4/8";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83F8606A680
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83F8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HL/pE4/8
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5430f70c827so7459011cf.2
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796821227; x=1797426027; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=HL/pE4/8pLJuFyeplL4HgMLtEza8lAV4nt+NI/jbWNeB0h7pOydzf8QL6xEqKTcF/i
         H1m5djUmAaHra4sSz5q1FBJd4S/RlAUAzDZYXh3wZJN5Q+3ElRIF+9Dr/9qbuw3ybpjf
         txRPkRzslwsqOtU9YAsRdjul4LWPiB++UqmZUoxzhPdD21DGf7JIcIjPnEZDOlg/ifK/
         J5iuzzI+oexfdosQeN2m3pwQcVJgJ3k7AUWP7PNjgvng/BirKlatlQAZqrWDSinUbK13
         X0++eKg+6+jN1SNQM3CB2wgLxLFFRxxOtJOcTRpo5p/zgwYL1LztGRzdiNbyEeYcxyAf
         F9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821227; x=1797426027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=jLZhhjS3aB/1hFCo8Qs6xS6MXYPKJgf7soGxBfGhyyxGnahEGNObZv1CFSMwduCtNe
         JYtAueCpvWtYCjzTkZo7kSeT4FoeHQgCmSylCzk3C7BMpZC9uJsnHTCxQ2TJ8r0it36S
         o0ykiyozNueLqtNahvt1U/oyuSwv+mIvuqSS/VaVdljyqwpL3c8u+f+GbMCnuuIpGQvr
         03EJIVFCskpvATIkaRkUSAb0A6nY3dbDGNi8jdfIldSZwWo1RmGkkjIMm8GhQOedHGv1
         oql9onM+AVbohMlSEstbGUhz4EjbjGNO23yH3bGKJjejgKTEdPdVQRFzMgrEO2AYx0Nr
         Q+TQ==
X-Forwarded-Encrypted: i=1; AL+hErGKYHpT84wSVRG8f7pPwLaYjUjaMzXmkYKfzdWk6lv4k1DdeBnhMfgZA6rveUp8Oh7YjBzuPeY8qLR5/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHw1eU2wctu8iYtgmIbmJyNRm6QxrqEbFHzgyLfz1kZDCGCgho
	KYnnjWT4CxC7hOLpOBCiSbmR+Wq4WslasuHGzfjGh781zgDAAVtAXdt/JQz3fJLab5E=
X-Gm-Gg: AZFdTZcT2rKPdhNIsMPnjKqRHkpoZHOLllkY+MdrOqr5N+o2q7Dc0icyMtzJPXQfKy8
	Ha+Mpo+svehl1jGFYQUGlOH5/EnzMFmvnHPNH6XB9gdQ432eTgpXY3iNWmXwjQ19OWCsWKRoeNJ
	G8lMFWxn41pFPWnQTeNtxUtDUhbK4uEXFkQtMe7Iy10mB6+Y4pb2zZ1FZTcdWI3MoGXZ6yoeN6o
	MlvNDE3/OKsjgbQ72P/xynDfvs7j/+F45X+Ua9lCs+Gnz3AjizbJB3tEcIVWvoOwJaOx1EvyFC8
	vPCfxMSp20/sMGQ/Pd2PPsRwCX12y0xC27A6IMMVyEVNiRZNiQX0z/UocvqtiiRAsh1pBcopXKB
	EM/KfMEz6kukyI6y0sSd96UNwTFchLZLQL1eA5xEGbXSgu46x6lItZ/Y9EEE09DhDs44m4rkCMQ
	Xoc25O4L8WMYpxcMhX8rbEJGlk4Qo9P99maFPr6yNmQi5oHj0sZgJ8ErNCT8EEo94eLuVNGlnUx
	TLJ3r5wPsf7oi5qCT6UQgLTXWhNKzvajsGv+B9UbcqqSHcY1vNtxcjh+8mmqdmdc9YoiWz+bNGJ
	qx9QlFQpCH1iNcUT3DDoV39BNN7N+nXCydVtH2j8iGfxcIBUdwiOU1jN87H+Djwc6lyIYg==
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55e7d8cac11mr41223371cf.5.1796821226447;
        Wed, 09 Dec 2026 05:00:26 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c469b40sm20824201cf.18.2026.12.09.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHHV-00000006qeA-0A7J;
	Wed, 09 Dec 2026 09:00:25 -0400
Date: Wed, 9 Dec 2026 09:00:25 -0400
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
Message-ID: <20261209130025.GB1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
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
In-Reply-To: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>

On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > It is not multiple devices, nor is it locking "in flight" it is you
> > cannot disturb the VM's context from the host.
> > 
> > The host cannot fetch measurements while a VM is running if that fetch
> > will cause the VM state to be mutated. Very simple statement.
> 
> I get the statement. And the state is "digests". What I miss is how
> the host can mutate the state to corrupt the guest. I am missing
> some assumptions here or I badly misunderstand the specs.

Guest triggers a collection
Host triggers a collection
Guest read digests

Guest finds digest == host collection, fails. Guest is now corrupted
and may panic because it looks like the hypervisor is attacking it.

> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
> the guest's nonce. The host sees the nonce from the guest and
> figures out that it is not the nonce which it used for the last
> measurements fetch (for another guest or for itself) from the PF via
> the PSP. So the host fetches the measurements again, with the guest
> nonce, this operation updates the digests in the PSP and the
> TIO_MSG_TDI_INFO response.

No way, the device is free to change its measurements on every fetch,
you can't guarentee the digests will match like this.

You must block host measurements once the guest can view the digests,
or provide an API for the host to do a collection without updating the
digests.

Jason
