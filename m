Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047063;
	b=FsImQaEeNaT2SFSIZ6w0gAeHwYAaWDQqJahpacMpIptGEXvsk0jch8hpGnh54atXxS8O
	 kmOisdT7VHkNW93EiMBGI3VQmwkmnQt6IL185iXGkATpVSUTytBtGJdO4un514VIk38LB
	 V/tkb3I2RapIgaweTeN422J10YDe5O9Avxh1SOTj3HR7e7DBBVqa6E/2Pe4vGc7GEPhLH
	 iC9fbmJsRglgEJudgWKMQpI2GC2LB64v6XbEYVoLhD/fBzlj9vVXvlb+UMvBVPMx/+wmN
	 yfEN4NIhZGMckFCly5Ol7g0HgYemSbVbEM8m1BJbIRTf9+iNiFXLWmd2QANhRyNgIaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
	b=fg/Zc/uLT5bJ+KRM2u+Q2WH/+rxiCPYQgtTQ3TUI3KaVhTkXNUH2eUJpzKYwN/aRA3CS
	 CIjatCjYP8JNbxMcAerta6ta5+Lv1OYwButpBYXndpqovHk7dWi3yAeUWyQDpOsn2BFCL
	 IsP/eI1/QTmpkwqCTpl8oWnvDUZxR2o0Te8yj1I1iV4JuYxWLqD8H45KXaQ9gY7DVO10j
	 WcfAzC0bQG3gvgrN279wCKwROzcx/iuNUiHqfsOqk2KemuginNp5YXoScidfdq1H/VYu9
	 Ir0maNTL/+Vle1jNmQY72RZy3FWhfofFn9xtwQQrqKmdHGQUzodf1DczhOAgXSBfYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/P1u0wu";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2E7606A333
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 17:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/P1u0wu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so19645735e9.0
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 09:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047061; x=1798651861; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=p/P1u0wuv2JT7eCNjk+y0wLzWzcYHKkbWwdeJ4aWMJM8RMFnn4QNxnWJOFu4Gzxg+R
         g0XtBv6EDZLdsMqCoTs9zYPrBCT61Zl9ruQaBvaT/IkZ6gEiYtv2WJgw46uyz9RJ6+gP
         pJ2WSgHErUEPQvE0UU+UAJsgRSabXqkjFkt6/Vt7ADcwWIRSum6wzMcf8QQF5CqizxIP
         LYvDN2tTdtb1I9m51wpwzlzryoTb9Kzdb8npejgeQ6SUcJTi6zOJeah9w2lfioz+fgFE
         rZUCpo76p4GAHuFDf4J24e08cDQGb8fQJH+SuTVE1K25UNX0lRRoShEeyh4hUWsjw2D+
         /b3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047061; x=1798651861;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=hsfy03bWVF3hht6PGn26QExx44YdBLNMGv/+MVQRhAS7DSF9JULz9srgG0ua1Bngp0
         3p5pXb0l+tDydHDeWwQhZK2Za7xAVK0Ow2wnI7AFyTjPgn71oA6x5lD90GNVi3lRGe4E
         1y/rLDft1TsKv4lHdW2v0xrdGTw0uwlFrrcFJS3p7j2IHNVTKwsgQHIECs4mVsu/HpiU
         wUgifYoMoX7jAOLsuTnpFQ2HZEmSZQwn3uxqaPhsfMOov5CvdxGTFN18uwl1Q8ooUT8y
         9yladyPfk3nHvn7YUCAf38ogKM9yIBQNUhf17dOHxkipdiL3AT4mwllB43VrkpE4OaHi
         hvdA==
X-Forwarded-Encrypted: i=1; AL+hErE5RApyMYhrCveacJAmNL3WYg6WdQ/7IHGKeTBHpOH0lJ0PDW/dYB9d88VCHpE9Xaj3oXOeobe6fYxkvQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXcfN2NlHIdriA+/IU38W4jPKx0pjpG6P1XSCaoI+OSvezU0qf
	koLlBMGQl6YGapfslEwhdYH/30cHp+Aj5Lbbf77hxHTvewQglaVuw2ks
X-Gm-Gg: AZFdTZcDjdRlTIjvZFY3b/XJVmZfZTsW5ipgAccW5w96jYAmP8HIbupaSBM30Q4erOx
	mU9cHw8ttTXLAX2p2rRdIU2/xp2RZTCFceT6ZxylGeSv9Nw0wxgunF/c7KyOqvBJdeQzQ++vBaF
	TvGuyaWtglXHreEtJsuRLAhoXvx/MB0wTBhlnSTRohcyakifOhJeAUccEkT6e4Uk9KHOFlwBEdU
	vKBhF9lQbhsq6xsZYEd5zQhLdmnXCFiHiHjmcWgiPjpZx1gPia0Z9/5sh1ZbJGddCZhG02Ua6mJ
	qves3Bmbs5d5Vrwv2DBa2fW3z0S01QXoOGNX5Tig6f3rCvrMPZMNduaPWhouMPWqc7+1hLi/mj3
	Ly8PMnDTi+7B4a/NpDDMJavVMIIfD8ajY6FRq//htVFfSI+ESWU7D6DJAKoqd/iPdxP59CjxFc0
	Cd0Eu8Y3uM7rvTtb56fy/tcyCJbkS18dVSgjGlGzeKnbhRu8oA7E46Yfh4weTxLTNwmRBRgJhKb
	ip1peL4zxwtC2bgCWaFFsWXLIjVABgTSnJIt2qBaopYWRfeRus5eeWMze8F2ezg4bzzYsglJPB7
	qGPHrPipNgv+2riNizIjLuBvxQtc7RqLqS6lpl34j83BoOa8aDo0NXqjjMRY3RnqsXRsVKBjQOQ
	rxbT/U2iUT9wDq8FlZ2U=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr93894005e9.23.1798047060953;
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm295046675e9.7.2026.12.23.09.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:30:58 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Georgios Androutsopoulos <georgeandrout13@gmail.com>, dakr@kernel.org,
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
	stable@vger.kernel.org, abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com, robin.murphy@arm.com,
	a.hindborg@kernel.org, ojeda@kernel.org, boqun@kernel.org,
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, tamird@kernel.org,
	work@onurozkan.dev, lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <aywFUjxoz87AZjb5@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
 <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
 <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>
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
In-Reply-To: <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>

On Wed, Dec 23, 2026 at 11:15:17PM +0900, Alexandre Courbot wrote:
> On Wed Dec 23, 2026 at 10:28 PM JST, Vishal Moola (Fractile) wrote:
> > On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> >> DMA_NONE is intended for debugging purposes and is not a valid
> >> direction for DMA mapping or synchronization operations. Passing it
> >> to these operations triggers a BUG_ON().
> >> 
> >> Remove DataDirection::None to prevent this at compile time. Users
> >> requiring a placeholder can use Option<DataDirection> instead.
> >> 
> >> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> >> Cc: stable@vger.kernel.org
> >> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> >> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> >> ---
> >> Changes in v2:
> >> - Remove DataDirection::None instead of rejecting it at runtime,
> >>   following feedback from Alexandre Courbot.
> >> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> >> ---
> >>  rust/kernel/dma.rs | 7 -------
> >>  1 file changed, 7 deletions(-)
> >> 
> >> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> >> index 580e1c3427bc..19d05f667758 100644
> >> --- a/rust/kernel/dma.rs
> >> +++ b/rust/kernel/dma.rs
> >> @@ -322,12 +322,6 @@ pub enum DataDirection {
> >>      /// The device will write data into the buffer for the CPU to read.
> >>      /// The cache for the corresponding memory region is invalidated before CPU access.
> >>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> >> -
> >> -    /// The DMA mapping is not for data transfer.
> >> -    ///
> >> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> >> -    /// will not perform any cache coherency operations.
> >> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
> >>  }
> >
> > Thoughs on leaving a comment in the file explaining why DMA_NONE is left
> > out? The enum's doc says it corresponds to the C enum dma_data_direction,
> > so its not obvious. Maybe something like:
> >
> >    /// DMA data direction.
> >    ///
> >    /// Corresponds to the C [`enum dma_data_direction`].
> >   +///
> >   +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
> >   +/// Rust using Option<DataDirection>
> >    ///
> >    /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
> 
> Not needed IMHO. `DMA_NONE` is C band-aid, that is not needed is Rust,
> and thus not worth a mention.

Yeah makes sense. It's only for debugging anyways, so:

Reviewed-by: Vishal Moola (Fractile) <vishal.moola@gmail.com>
