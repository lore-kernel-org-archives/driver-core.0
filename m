Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899190;
	b=P9atgbPx+PuvgSoIHGfb/yX8Ufk/p35X8F0G82Q5c9C8PU8DdpH6GDyhKzqUl0blF9Uo
	 gmaL4+E6JTliroBjAPbRAurmAuMAqGh+A3RsKx6I7fOrBqEQ3LqQAI0b8ejuJB4+VSDTf
	 znDSQ5s2A/BCxCVWGKNbpoCGsLyA+opWZ1fLdpb82bZR3HI+ahvGdaM0o8cj0D5Ra2vis
	 OvLNRGsMHnn2mVagLBmssNUgCJOaXGGcWnBlliE6kcb/Eq6oJB3e8okjLTw3UPyiEAGDN
	 59gq4iZDqF7f9YVZ8UlPY8UbCSfylnFMdIR6bMBvEducZDdpta/U1UsuOKjeBxhxPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
	b=A8Em9mORG8MOgzqVvRf224H6GsUjHKyMDpxioV4teMlUMVXSwO+lepxIEuvVZj/H9VIK
	 4Ang9DNbCRJE02kMhtEpgTjmwvgDBrVHSq4s1M/e23fYJQUexKtcT8MJD9ncUR97Oicyp
	 Z6Cl5W1D3wMRMMm1NLz6YkNlD9mNO3md44/FSlMvPic1Gk8MZLCHtKV/Va26W7mNRckf3
	 Phv1AAUqxuS3wTtpo4M0yq5ScBs4u2nWeBtAkc9z8ANwJ3vRpcN3FkKFc9NVHPVDZzRFH
	 Qq1Sd39RvHUc6TFy1O0eY+AqVS2OG68pVIWA8T8UKyCcxfVrqndzrTXRfdZTMq/6pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pd41zO8B;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5407B606A323
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 10:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5407B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pd41zO8B
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so9294465e9.3
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 02:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899189; x=1797503989; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=Pd41zO8B+RqHzW9Ufgtv7VPrEIrJZsOiMj8nzdiYYo+B8SR4L9kEIkyh5ZyOXJOu9c
         Xry5nIlOE6y3KDVDJyGBQejPuToYlMlVTLXwUaIBUkAuGEjPmTHk7n7Bq0JkAl1CfrfJ
         orp/iY61VjFNov43/6JEk5SKf+ASZ6vSozPIsGWEOoqAEnKTW2r+4DofhbN/PPT/wibl
         SfHtIrjPPJCix4Lg7DrlZmMgMpQJQKdlIrIQS3GKX1uQCSyV/DVPueeDfi6Ezc0FCQ9l
         NRu6WdXk+/nb3iQmWV4RiMj5oOSZ9V/t3JnVUdzhLlHQZBWCFXPVwTSYZWhSlya1qtHt
         oIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899189; x=1797503989;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT0mD+xmhOrYifRJR9cldnZFLudBhZ7NGcC897wW6Ic=;
        b=BOheH7hX+HwYajZH2HwCsSJS0lK3gLUZ5DwalfYAeb/IsecvHdjF/2dYYHkE7f27N/
         zqK3D2TORbyJrkkYyE6oYF1vOqQGlrtRv9iC0W8DKADe5qbFwPHVG18p4YxFPchDcc5i
         TAa/b1+d3rkoErXzgDdaDQGgqHHJEQuu4Od9regr642Yqhq7YrneSHswZLCbCe56pmAX
         /pZApVUdNt/zeCeSvS+k8r81o6ZLbOfAfDe+KAYXOO84gAaUsk5b+s1hQjKrrQu8Z1ne
         MD44RbUOn/yir432dNgHLyi5c+jHZnCLr2gieIF4KSzZjmG9JoCIPV8De/ZIoRUn4Rxx
         qIZg==
X-Forwarded-Encrypted: i=1; AL+hErGZZL8EgObkvutSqg3S4oWUY3RQw8as+l35wjFyWn29eKPkuddNeedSLqvT9EDGb3i5kJSoY0DIX+wznQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8PLX3WEHGw4L9wLy/y06+E+RcU4lu8m+qKki4jBYaDNnvPfoCq
	Ru0Hn47rAJnUrApxgovRMYF8GEColzKzM1Ig8QwMj0MhiDibS/oXKgqX
X-Gm-Gg: AZFdTZfigdkQNnWj+9gDqaqKK0KsRgCXxtFwHMvuEhZeVRgMUsRZswao3mI3rb7J7LD
	Z0HXn7o24BP4cEuEnIArFe31VOcg1Pz4iOWXiT0cvFb4aSJftQjWudAJB2oL/CFc6dZfZ17Xaw3
	Txy0CnfzcENdpizvJzLppX4pCS0WipMmgb4ge6nhggaBJBg2ivecoJTboQrz/tB61S3PlSPGznd
	OhNSBGiXz+mptB1r3HSEGrrSXSL5MSabwT/2M5S5KOpIBvsYKTOSKARbmOl5ScpDjjdjCyULK7a
	jr4teYdLiJINUczJsqU3Y3PxFK8LZPndwYE1ldp4uUIqzJE31z08xLFnCQ4qdm9idz00r1vrAw7
	eY/Oq1RJtQfzYb48Il9C9DcTCdZoKeljwg+nUvfw1bh93M87TgZFCiR8X6Q/ve5VSV47yAiHZfC
	t24Xqi5KWeCa2k01sCkS1QiEQFWUKR4shW6YDJdnmreIB0IHCZqcTxhdynpXxxC1Vm5e4jTPJGE
	B0P3DMn5+a+7xXQA2cvm0VU5LCtOdXp/zf9CNLCtOcNMAXwkL3ejBTxJEEhY18cwC+jnUU7BQ2b
	w2jxNYC3dTECSZu/IFTerwNbieHxWjpo9Oj720Ta3boXGJIkSwSwxDxtiaz9/RoRLQ==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc0ed5d961mr105524545e9.34.1796899188556;
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm51899235e9.10.2026.12.10.02.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:39:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:39:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
 brauner@kernel.org, jack@suse.cz, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <20261210103946.7ba754b2@pumpkin>
In-Reply-To: <2026121025-yield-irritable-e7ea@gregkh>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
	<20261210091812.3323044b@pumpkin>
	<2026121025-yield-irritable-e7ea@gregkh>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 11:11:11 +0100
Greg KH <gregkh@linuxfoundation.org> wrote:

> On Thu, Dec 10, 2026 at 09:18:12AM +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:34 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >   
> > > The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> > > 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> > > init_on_alloc, all of it gets zeroed.  
> > 
> > The sysfs code may well zero it as well.
> >   
> > >  Most seq files are far smaller:
> > > on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> > > closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> > > status and cgroup files, yet nearly all of them had a 64K buffer.
> > > 
> > > Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> > > PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> > > A record that doesn't fit grows the buffer by doubling, running ->show()
> > > again for each step, and a read() of a multi-record file returns about
> > > 4K at a time.  Both already happen with 4K pages, where nothing changes.  
> > 
> > I don't think you can change that copy of PAGE_SIZE unless you also change
> > all of the other places that PAGE_SIZE is used in association with the
> > sysfs_code.
> > ISTR that sysfs_emit() relies on the same allocated buffer.
> > So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
> > can be changed.
> > 
> > Even after changing all the snprintf() to sysfs_emit() there are a small
> > number of files in drivers that need extra changes.  
> 
> Yeah, let's not go there please.  sysfs files are tied to PAGE_SIZE
> implicitly.  Let's not change that unless there is a real problem here
> that this is causing, which I don't see happening here.

I've a local branch that changed the argument to sysfs_emit() from
'char *' to 'struct { char c; } *' to find any places where the pointer
was misused (etc).
An awful lot of changes to get a kernel to compile, but I didn't find any
misuse (apart from some crap an amdgpu).
Having spent ages doing the edits I decided not to send them!
OTOH just changing the names to sysfs_buf_t and SYSFS_BUF_SZ would make the
code clearer, even if the definitions can't actually be changed.

Someone would need to do a scripted patch to pick up all the sysctl
functions that pass their parameter to sysfs_emit() for Linus to
apply during a merge window - otherwise the 'patch kiddies' will keep
generating patches.

David

> 
> thanks,
> 
> greg k-h

