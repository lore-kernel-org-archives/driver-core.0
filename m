Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574170;
	b=xrDedK2fHrLGTXEeDaBFz0J7EoIKls87PYhED5LqxBfxkBDWI3cOXJLQ7oh94BqRNPRT
	 Pdatqq9tmH6MRhBxn9ZWfJhTmd2rd1Wo1o3hbWnMcltSiUyxFIpYrcJ90h8vCD83MFXco
	 KHnZ/I/UAK2+cSzijdJKUk7SKsWBloJ9YowXIaUBCIne80GfB1kY4NhShWG7ptEXpAwsY
	 l/xd8queF41126CPrLClkaZwFlgJh85fXBkZzhqRg70HTFw1IW4BqzPTcPU8TGSDpZfPr
	 rmlN9UQThV+xmklipLFfaRJd7NeZveH6fyZDHB0D+XZz9jWSgYrNqugIN0T45gy8swQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XU91vlhOr+Cf4arUNo0qodO4OWhRJ5geBwT+UB1MGcs=;
	b=eotkNnEawcQl2rKA/UF3/0vzKtdzxxIWGgLI1ZgzDozwFIjTiZ+ibCXYezYi/eEDu1Pn
	 0mBWt5ph64Im3QdfFDMP1Bn6+SXm4CDQTZOUnfbceAibP3RT6XQ38vyDN0brpao5M7Q+2
	 60hqC2UTIGWfZsNNomrZ/uh4BrRV5JRU0YHPE80GdXW2/LwZhVXxzVrED8C2wGTRuQlZN
	 BdRo7goxjwkolvPKtXAeurerCVsjLTscne82GAt2bk+R/KRauOXs3EM9ZYYlYg9Abhowf
	 K0yjx/hnYu0vQ+79EHYkNSFuis1puVItPsVtWY+nDZVLhthM37NsbPhK2oPPLaeDhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VpPlmJYM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F16606A682
	for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 19:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F16606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VpPlmJYM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a018493d57so387245e9.0
        for <driver-core@lists.linux.dev>; Tue, 29 Dec 2026 11:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798574168; x=1799178968; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XU91vlhOr+Cf4arUNo0qodO4OWhRJ5geBwT+UB1MGcs=;
        b=VpPlmJYMm2MX3Y8pl9+inVlVvKhq2SwyvOLiLNziJtds1TdLnv3onnjAd1YfzvaLZZ
         yeiHlmu/yWF25TQTyp7/fMiXUqTfdIyLOjL389hOXNmHtZadG3FxAry10epk3SZSAr7l
         15wQIWV7Lhnk1Zy4X99hUDjIZbMTlX4actX7N1eTGX0c8g3XAqaX3r5u0oIH9e/9o8ff
         iEwT4luZBI+shcNxzpln/+CCbbPRht+gr4V1GusolBr4Y+c9H+x8iLruVqXtDpJZE6pI
         u46cwl88BQxNG+m2LJwUmHZ6iz9qzBgdqWn15GOekGwSGGCc2x5T8fQTTlfqKM0zdtGs
         AK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574168; x=1799178968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XU91vlhOr+Cf4arUNo0qodO4OWhRJ5geBwT+UB1MGcs=;
        b=L+CMssrZXw/8g76yc2AV78fjBVdlF6FexUd4kSfqFo14g8CQi/RuaDmD531JWUykhs
         Q3QS1h0AM/OkhX7kH7SD9F/5X77fBkWcF2WfvaeUbwDSnm70XCYSobrq9rsUnpw6oe3S
         3J9d3hhJCa3uNTisyBFAdtwD8uYP27INZ2jj3aoXNxUAo3hX9RPXT9uQHyn0p6t6zOzg
         FCBVPuCGiF06gZpc+jDZB4M7/7Mq7qFVCP/o8Hs8WuPx8RWvgd8inTfCqqoLAyUm0D0f
         Kel70bVRPTjBdwH4LJI4tN/ukx0ZK/V264H+YfwwqvtqTKzeKvcr/CJoH6EQifTdxZ18
         U8Qg==
X-Forwarded-Encrypted: i=1; AL+hErF8Cn2Pfst/u9qx/kcYZPBU82xF5T/WK1QkOqQa9UNvAlOjP+PcG4HU5iE+n2/ac6pg6n8b1yVRzyyY0w==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6XSfm5TY8cf/IxDNEr6RouWIeJaeuRxlgbYsSIhP1LTvNdpLf
	P9qt7OEnqX2u5ZLSlI+LLkHNbrX0m2MbEZB53yvBA5+QQVj64LZ62+3sP/oY+o8Vww==
X-Gm-Gg: AZFdTZfoYrcRJ96JRheT46vC2feo/uoI/qoDuyvcjnzy6KMG3fLL38E3wTof6fSu+jN
	ZZAuz4CsCThn3xa+eYxGEASDa1RPbcZEnlvUXKNq/m5VwKkeSWEA7p652K3ETyDptPK3+w1Pt9G
	GwOtIlY9thRECGx1fJS4bgbscdiv4w0OnaEEQZkB/k9UMUevvXf21I43/vP7Q0dRKJm52+ZmgVl
	Fgz8jJW9/bcQXzrw+3A5QlN/B8fx9OTBEmr6TC8fENWBmhJ8FQsTH4Jl3MXU5DalfSRazROwJVJ
	t3ny7I8OPi3ZlE/1wh1cbDVYPHEUIdG2C6sjpQ2WgBi+UJpapdtHZy0f5qkeMreNTgqsOIgV0gR
	yHTvMPaIv9HS9avwanbjwTfXscKIwFwCHKpBoKmq3U95KogICCctaMyMm1EflKNy7xTuLIdYwy2
	IojHQkAcn4ujZ/caj1XfpUHp9ibkMXgikFgHPEflUPiZEYLSKl6TB/mrhjf2RkIgitbdTq8TQJb
	mH/0UzV39kKFe6LKvdohpBBVk6kbxVAWHU4xaANZHcjZrE2lQe6/URjULe3qzfH3w5oerKf8JHj
	nPVYUYYV8AMBnuMB7U6le+K1UuVJk+XDPyPqERug06QGALnYEN89sQIfA0tfBNjip2mJC9T/xMp
	RBYSxu6/+JCxNwfxE
X-Received: by 2002:a05:600c:34c1:b0:4bd:c797:a0bc with SMTP id 5b1f17b1804b1-4bdceae711fmr4572505e9.14.1798574167935;
        Tue, 29 Dec 2026 11:56:07 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm42385044f8f.39.2026.12.29.11.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:56:07 -0800 (PST)
Date: Tue, 29 Dec 2026 19:56:03 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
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
Message-ID: <azQQU-cTRQv_95Jn@google.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <20261221232204.GC357007@nvidia.com>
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
In-Reply-To: <20261221232204.GC357007@nvidia.com>

On Mon, Dec 21, 2026 at 07:22:04PM -0400, Jason Gunthorpe wrote:
> On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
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
> 
> I think it was correct in the following thread: no, this specific
> check is guarding the kernel for forward compatability to when the RMM
> can support CMDQV and is booted on a VM that properly and rightly
> describes CMDQV in FW tables. This kernel must ignore that instruction
> because it doesn't know how to secure it.
> 
> ACPI works weirdly in a CC VM.
> 
> The ACPI itself it not directly trustable, but we measure it and
> report it to verification for inspection. This is a measure then use
> model.
> 
> However, it is unreasonable for the verification to check everything.
> So there is this other process where the guest kernel reads something
> from ACPI then it does a trusted call, eg to RMM, and gets back the
> same information then compares the two are identical.
> 
> This reduces the amount of harmful stuff the verification has to worry
> about.
> 
> Checking the ACPI and then following it as normal is seen to be an
> easier fit into the existing kernel. Some key points get hooked and
> confirm the ACPI is good before we start using it, but we don't change
> most of the usage really.
> 
> In this case to use CMDQV the kernel has to do a callback to RMM to
> validate the CMDQV parameters from ACPI are legitimate. That callback
> is missing in this kernel because it hasn't been defined in a spec
> yet, hence the above.
> 
> This is the only place in the code we can put such checks. Nobody
> wants the bootloader parsing and checking ACPI, that doesn't even
> compose correctly with DRTM. RMM absolutely doesn't touch ACPI in any
> way.
> 
> The only places are the measured trusted kernel code, or an external
> verifier. Things that are easy to do in the kernel and can be done
> automatically should be done there and not done in the verifier.

My point is to challenge such model, beyond the forward-compatibility:

1) If it is unreasonable for the verifier to check everything, how is it
   considered safe? what about the other properties the VMM can inject?

2) This patch adds is_realm_world() in driver code, who decides which
   properties gets one? And would that leak to every possible driver that
   can exist under CC?

IMHO, the bootloader has to be involved, otherwise, the ACPI/DT santisation
needs to be done early at boot from a separate linux component as a whole
and not in drivers.

Thanks,
Mostafa

> 
> Jason
