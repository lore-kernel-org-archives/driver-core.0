Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651427;
	b=fbcMgBatgp/C7ZwmkCV2V5sOru1lbvSMVEHgcfCdcCusb6yf7YaIvu+lmS/KMUSwub+q
	 b2JqX/yXrKgwRGW6sCf/R4wMDJFauyP9igsqm5t4a9iNNTpuF1+NOlidzYc6J+u7jXQqD
	 nlWnfHJdRPaKLvzg9aKwHWbQaSHp3ldddzYpgFBpJ06Kegz2JJi21pgkKQkZd6V30KXGx
	 T77j+76wBTPzKYnz9MoabWzIXoK6AYDOgH5YxwmNoKkZlryFwqlXiNglqPIt8ZCBZ55qK
	 JZwJpghEh78ggjiW4kd6QB/6mpdZO+eo5cHR76HNAYSZrf2zwigCf2r0z1Q9rutNy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
	b=agY0YvOPL2YeYDiAmHKGhFXumTBosbtem7gCcHtppVw0JVdi/bVFRweywTdLH7WDsz2f
	 rRQv2zAUMh0BTxIcGlEk5JpiGCVst9Uc+z0tahYE78jO9SDKGTiMiyc0YMEV91Bf8/m3Y
	 vr6YVqaIKf58VfLI6eZk3axzG8Pec4rhbMNKdW/3PfDHFOYdtYDO4r2VjqvSvGDpYmwZa
	 cSwkYtFuxKvdrtESJ2KSX9PpFxSyGBHsnY3lGpkeziS5D27Qkq10AqLepbEXlR2oGFL/u
	 qGR29BaQjlinyH3o53yChRY4qdibOMXmBcomHNca+dpknFPLUk6S5uLK8egvsZLsuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHcjP+p;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D4F606A31F
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 13:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHcjP+p
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495d543b91so207191985a.0
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 05:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796651426; x=1797256226; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=YnHcjP+pXPqKdZAsStg07nVVOqAepwYIgNEyUCyz17dT81zu8/1zRGX5lU7Xv6lEt+
         WJ13zJMLW+W09mdqgYrQ3Rw5vq6sQGsWF2jZXAWBXo+eViyVVbtJKIW0quA40MOVPkR3
         c0RA4UyElsAO9jRZHfdNKKb/W/4tEj/qK4jtKyIvWYQiyiq7xCPV7ZyCA7nqUVf7UxDc
         sAyhGRPRAeJ9lj9PqQXQ4VH6w5F7/SF+9dVyOEpHICXW7TpsqQwYtABwY2oH/jmI1iCn
         igLKiRcv5tTh9wh3XorMrQlos4O0I5XWIuDLanDlj4pvlaDbMUUbi9brymPzgGMMsdHs
         NddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651426; x=1797256226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/zHezuKuZwHnpLOqsMcYv4LLjRH30W4081CcSXNOU8=;
        b=YsII/7hLMVwCnXu4plFEV97yij+Xun5gy2ySWU8StvZIuACrrsdTZ77mBuDd41V7xG
         s3zXtVzWBT5UYw8ZeQTIXjpvlcx220upsSdjASDRyokJGth0KgCSIMjrfeNngHOnxj76
         7Q2mHiy9FNtsDq+f48zu/HPP/Lp6l+r+edTpbRsolOSkxPPsiwjPCz/tY0pXQhTQXzOs
         sTaXoe961JfNeoQUEo2VQ4tsrQarMD83avFt+kU5ltIgrcR48gqwHe0WBuyRgwzlrbK1
         4FAwuc0Z6l9KC0vMgNMYTQSrAJtR+jqX/xrNliWmS8Xvi5TpYuG/FpVTRncjaB3q+tUZ
         pxqQ==
X-Forwarded-Encrypted: i=1; AL+hErE3AqbIfDgq5tPl02vkDd2z5uGu4otZruPUpA0klpOGwbkRGPE8Qp+/0NGxJFyzuDjRYP3/9OmJ8v3/nA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/XmxvWdr/zAgo5tdKdKC2JtAFhq3R9kQdHpEfmjCdfeNXKoqCf
	RqQ/hUSrAsaREFYVlX53t2kcRtsOyi3V911kAEgwnV5VDZYhtZZlTeeqWP2zbJi/c4o=
X-Gm-Gg: AZFdTZeCeL2lquX9PQgUjYI1TLPYLgZNOfc+mzp5GRd2EfMzyJXXNEwOPaNfoC0yjzI
	BqRSAOdW28W2xkYRE71BhNr/adtpdENxN42zuZmK68BXvleAMoyJVFp5/lCVX4L+7VfS/tpauqe
	XatHrFd5K07/ReqwIZmVK+fIqD52/CYiz215ti1XYN9+BdtXkQ0jPdM7zJU7mU4O6GY2/CztG/S
	llbvQ+R75s1NexUokK98oJ1vA7TmQLhlCpqfxyjroNbw2lNGYdjZ+lJn6WK+mc3yWI/wAMW+bOj
	OVxPdmwTkQjWMAAnKfYG8/FvjXIBq12HFPTD5L2IpV+tNZO1KA/B1yJ1CslFMhInOG3nzFQweq2
	UwP0gNDdeaE2ut3cH0EOMx84loMeqQW14wr/JTrHS0R4Yo7/0EVaYEPckAnOu0rXuoNTF/unNAb
	iQDvUXvyNsa6GKstgONr3I4oFo96QPhRpJ4XPdXSGxtR/Wr7V10k23sFGO9gD8VDhmWsy1ZMSPE
	4/fP69YzdW/vBYuQFq2OWclKZNBkt8KgXBfTZyjbSJz/GnC6eOs3isYcij7GoW0nNn7Elh7zncp
	UCCOBDMyNtH5dLo6aTinhyJxvekZGW1CVM1RNnOWLaSk3fUwQt3Lx6OUaUfHWyo9tXv3EucSR2Y
	QBClZpkVH
X-Received: by 2002:a05:620a:1b8e:b0:949:7893:397d with SMTP id af79cd13be357-94a82793608mr1530777485a.23.1796651425976;
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm932861385a.33.2026.12.07.05.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:50:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaZ6m-000000000h2-33C2;
	Mon, 07 Dec 2026 09:50:24 -0400
Date: Mon, 7 Dec 2026 09:50:24 -0400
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
Message-ID: <20261207135024.GN1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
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
In-Reply-To: <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>

On Mon, Dec 07, 2026 at 03:52:34PM +1100, Alexey Kardashevskiy wrote:
> On 2/12/26 00:32, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:
> > 
> > > I have a question on this:
> > > "Independent host audit must not change guest-visible
> > > data; current CCA has no separate host-audit measurement operation."
> > > 
> > > TDX is the same, i.e. there is a single command on the host to collect
> > > measurements from the device with a supplied nonce
> > > (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
> > > (GET_MEASUREMENTS) in our case).
> > 
> > TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
> > to exist before you can even call it, so it is impossible for the host
> > to get measurements at all. This is obviously broken and ARM will fix
> > it.
> > 
> > TDX at least doesn't seem to have that limitation, but it does have
> > the issue that the TDH.SPDM.MNG always changes guest visible
> > information.
> > 
> > So the TSM driver must block the host from calling TDH.SPDM.MNG once
> > an iommufd vdevice exists, to prevent guest corruption. Intel should
> > correct this so they can have full host audit as well. I imagine this
> > will just be some simple ERRNO return.
> > 
> > AMD seems to be similar to Intel.
> 
> This "similar" confuses me. On AMD, the host calls the PSP for
> measurement for itself and for a guest (and there is an additional
> guest request for the digest), nonce is generated by whoever wants
> the measurements, I will need to take care of a race (because it is
> 2 requests to the PSP) but other that that - host + guest or 2
> guests - the measurements fetching works the same so existance of
> vdevice cannot be a blocker.
>
> So, a silly question: what is that exact guest visible information
> which corrupts the guest if the HV reads the measurements and
> changes that?

AMD has two messages to transfer the information.

The decrypted 'guest to host' operation to read the interface report
bytes itself.

The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
MEAS_DIGEST, INTERFACE_REPORT_DIGEST

You cannot allow any host operation under /dev/attestationX to modify
the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
has.

Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
is no locking way to fix this.

Since TIO_MSG_TDI_INFO can only be issued by a guest, you would enable
the blocking of /dev/attestationX when a vdevice is created, meaning a
guest is going to be using TDI_INFO and now the host is disallowed to
do any operations that mutate those digests.

The FW fix is trivial, just provide a bit to not update the digests
that the host can use.

Jason
