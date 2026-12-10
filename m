Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894296;
	b=I9OLVXFmbpbyGRpPRGiSuccnhbNY9vVF2JC1bSbatiXNuKtIG+xtIHkwHHRF6+uT8O5V
	 5YBnt5Mvv4tNV/Hj4aWKY/3HUqZGF+xfTLpSQjHLGiMa/sv7eCwHX0V7s/jIAbGlSKfCa
	 B9ZlFJVnsy5YapGVZPuppLaWV05bsG3C6z/UNl4x7NktCIpcIEgrZ+F9rdO09PkfGvRLR
	 jEkC8Vyz2pqMf8GzvZFbG8rnde4tzAwrhFDl6uj95jCRTL6DFvUzCOp1aggxGfY6FKZkV
	 tXtpLDYwUnnDO0K1KxZO6dOFCTPevXJrNBSN/eVaMkAql5OT7h+gO1UAnHXRTDeHttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
	b=00lSqxwK9M8wY36yDxNcT9IEkMEhVPpzmI5S6cfpYwsPP+HezeMVA/oA0fObeHDgENqY
	 zcc54V8eqHnufbWyW9+pE2nd/P7zgJ4XFrU7317YM9zfJ5E6dQC/J0lGUZCtOmWsBxCg0
	 07WSJYk73Daxo/onx71esRaA7W0Mr9Mpkv4U6by/pAyJCpXjfzNsz4LaKEu266De0gJ5j
	 cPIl12tH+kKujz9xS/U5EMAU5hgaNb8tKQitz70XdXNamYneR0o5vbvoOEuwoZrnlPS/g
	 mNrC7D63p/JH4ZFna2xGsQkl3X8NfgPQXCYH8ZLmR5kghNxIBX7uBtFXNtJHdsA1Fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqiN4YWV;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34BC606A32D
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqiN4YWV
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc20334795so2828765e9.3
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894294; x=1797499094; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=bqiN4YWVQPYEljX5DpFMq5NS/cvSyBj+9nXRd8v+U895177tfsrrGMspgNQ93doP29
         xixa+kIeOJmHxAq/w5h5b4Fi19fuCpREXnhnA6yzSbKO5++8ce+CsoLFjWBl24+tkdAz
         ZAmK/7OJP0I0u2Mm7ce8L7RGxHATP9gQVuDRqMQXz98SgW6+8SYP4mvNiqWg9aV64awA
         aLqwTXwjsBfLCTAXReZVGPJ7zgqfVr0L8gG49J4DubODuC7jabHeSDKYAP+uBCWsxASH
         3Wf8lH28taKBz4d/ELJEu86aM+3xIg/AVnNfym6+8Mt5zqk1BYmGnzoiT1y8ZBGZIKBR
         xK2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894294; x=1797499094;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Heu4xxSyVeIzM11HhccB0m/OTRgAK6XrSIfs3zVzNFc=;
        b=0Lr0qyoxhezHSVAThq3DTnLNJV6JRNDjtDhK96v/LMQ5cGQk1d5c7xGBULVoS3fUCf
         EdfzVkzxlJTAbvZV7vnKof+d4sGh6YlDfNal1lJkS9uOlU+qQPv8M2YLlBSCa+bbtrVl
         URHrjAcqdM9QqnRcvmvAAOHPCG8LOlXAXvSOK5lt6PXQxkcvixtsUPB7/hcqf+Ea0Evt
         UzCDaOt/rnRnlbHnqhSPVRyG0igSc1jFO7xvQyTjmQMpqcz1mJNB+FN9IO9II9CWkYmp
         gOMO/Mgm+5CiRZV5Yvr9p2U5h2jJGPODRV2yE2iy5MhPx2Fw8p5sJ1x8PDU/aflI8XVV
         5Efw==
X-Forwarded-Encrypted: i=1; AL+hErGL3xDwHoDhAPROkMBhPHdHFLpCADq1pdzKwEWouyyrO/ZK5GBQM+yxn5Ai7TYLcDMw1tom6+h4dK5AZw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZThP746XnDa8NZxjQABE6ZVNcHETRt4rAKL6haBtXaLNChCJt
	JVwMaznUIkq5SAiHI2MJpzkM6gVLTeEaFb8mdqKCxEiWOgaHWpfHvKcc
X-Gm-Gg: AZFdTZcGrtS5KMlCQWNvMm8qJk17goG5u/Nh2UZP3htBCowNcfXwnJoPc19hw89Jjtw
	k7aaOlaU3kjO0kgdIRVm5jthGnfsNai8E2VMO50JezaCkOn0Eh1wmU4MZQS8pGm2fqLIsDk8PL7
	jX2D//+hmgGF4egYbQ1aXFi/CLYAQHmkW0P2d9Grgw+C63CshpEEVlLu1ZioO0tMybntqJ6snGe
	QXMJQ3eLQIFmaZoPL2r/jme5ERr898Ib8kYtImDspLxntsFhWI3qgzP32WcpphElMflQVJdLs2d
	2d7ASuKUY05FEbTi2ELYcwWHdFuVduEE5D+YpbKCjVRaoW4jiL5DRU3OxnDA0BQ2dZgYc4Lv44L
	9wRgRQA6j3Wr50mfSWbDLearOwTUNVyPX0kSWUKV/VBetaf1Vf5nLPNixlOfQ7MSib9PQWn1kI2
	I0kp0rpaKmcObK1FCRiRWQTefNFdn+k+ntt86VE9xR0xOnn/EjnzLqe7bf4ri4rIx3g4TvbjWjx
	jETftPfB4r0WYA2uZEsWAQpBy8UWJCzkCS9jG4U+JeLxcVI6dgDKFgrjyeppIadqHqnUZ4ZzeRv
	3eka/+UtYJcZfgQQTZBdgKfugV9RtwjMrBfEjzBnlADs4dp5F4Tu827pfglTA6A4lQ==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bc0ed2ed9bmr108066385e9.21.1796894294165;
        Thu, 10 Dec 2026 01:18:14 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0f803sm19173215e9.3.2026.12.10.01.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:18:13 -0800 (PST)
Date: Thu, 10 Dec 2026 09:18:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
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
Message-ID: <20261210091812.3323044b@pumpkin>
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-4-usama.arif@linux.dev>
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

On Tue,  8 Dec 2026 14:23:34 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.

The sysfs code may well zero it as well.

>  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.

I don't think you can change that copy of PAGE_SIZE unless you also change
all of the other places that PAGE_SIZE is used in association with the
sysfs_code.
ISTR that sysfs_emit() relies on the same allocated buffer.
So the PAGE_SIZE all need changing to (say) SYSFS_BUF_SZ before the value
can be changed.

Even after changing all the snprintf() to sysfs_emit() there are a small
number of files in drivers that need extra changes.

David

> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index f4acbb8f9f2d35..d3fd283fc43043 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -18,6 +18,7 @@
>  #include <linux/cred.h>
>  #include <linux/mm.h>
>  #include <linux/printk.h>
> +#include <linux/sizes.h>
>  #include <linux/string_helpers.h>
>  #include <linux/uio.h>
>  
> @@ -42,7 +43,7 @@ static void *seq_buf_alloc(unsigned long size)
>  static char *seq_alloc_first_buf(struct seq_file *m)
>  {
>  	if (!m->size)
> -		m->size = PAGE_SIZE;
> +		m->size = SZ_4K;
>  	m->buf = seq_buf_alloc(m->size);
>  	return m->buf;
>  }

