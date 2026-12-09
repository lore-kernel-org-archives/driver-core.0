Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815539;
	b=KlxuGclkKT1wgEsiyOhCzOENZHxwRvhBBFHEh6baTdq/NBUVTJzWvrux72xRPkL5W28j
	 mK5PVhFjL0UfNSSMQlqbYlFQwMQtIxbkXN0DzTg0k3u4/a/NyNCYmpUHWuIg14QJgk+Vt
	 ocuL6Hwu1VBskDRFoPpGv1itoahK2Ioff8BZfxcu35HlxG1SjtfMy4VyyJvATzX3oLy6a
	 aN/0s82gdaRwdJU9qHL3K6DPvl/pIA53aqglzV036p5io9WCnu+/WNoJvfHq2uCq4YaL+
	 gWddeEnt1tHuDhqFwPcAEM1d/T4Gq4wFfn0TB3BgaSLZmcIJdJyWkvnj2tJgc3lfubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
	b=knzTCzvWmYAH1CtqiQePmREAyjja2yLAdSP89QHDvsH7sdF10a2M4Jdl7ozu2l59ciVW
	 t3Veqy2fnkloRE/wLkT8yZ/OTFuTrtoI5WUMbAPoGEas9YoOORU2g62yCCfmNVL4eDMVI
	 ssoHq/Ft0b9Nx90MzldjJAMwCTp7sOCDwa/i2V3x35aLImhlDFDgaKZIoMKlrPfulXkqf
	 cydBp5iwnu1CG6SPTL/PlphTRN6NZF9Fd1P6cXABxcQG16jWeh0pTUqbsCm71LJ+jE61K
	 Nz5uHtP04ghBNPqQ+ZrGSALisLxf0C+8gQ6pq2B+swcYlXYXWdXGtbIm47Z7gC8zQbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I08ruLGJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D6B606A32F
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 11:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D6B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I08ruLGJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso5221305e9.0
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 03:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815537; x=1797420337; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=I08ruLGJcPvq+5a5ayrXdtrE92iBJ6EvSRQaDvQDHArmz+VgBPtUid/1AavnYAHEa+
         3YTiEmAbFy+sWTcDaIMbjUwx5lgBuQRDIPuKx7jB90qr9HhLQi3p2zkf6SCWB+8dyrZw
         pALkaH2OCkHGdSD0YItRpEYZ2XcxbQZsuqorZdQ1576MJXFJxrrw6qfzW8gy8B0clJuX
         x2UL2WBNKfcp9sm72Mu3uTbRzoq4A4/zOn6BSnkfpK6KEFZEnEh/TveMxv8ddsDL6GN6
         icBMGsEp+iWAtPOa75IeSUGiE8x/qWDIpDrBJQfPNcOEpWdfBdCvkRzBxbcPsrPy17N1
         P59w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815537; x=1797420337;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgSMfyXFDPxtZbj/hFkfxGX2vF5BIUw/D0ICJWqQzvc=;
        b=m/5B6JL34aGXX9Kg4CmDdz2azrzokvA4ahvFJpojTtEL0vLAFhReJcwKp7mxpNI1Mm
         Ym+SUlPc7J3mbQCHKUXrPNVDQTv9j7brnnmS2mBS6QBoW15PNgegR0wh0T+jnYC4Z0vR
         GWtcLoxhPqPhZ2hILU6GWyWy8UBQjav03R8/l9Mq7KHiPrZi9HGAQxFJ0snCKrpYRsuU
         Q5e1S7TNJK1skC8znhcHz1LZ+VzoV7KrLDIBLD59Jzzb8KvORwp0jYnlvo9q7dd3ccOn
         ycGxbiPqvWVqo5f5YMXGzJeTMtS6pCvqKn4OlDJ7if7XjxvVp6Glxt8w2W5uQaAAhsrh
         d+tA==
X-Forwarded-Encrypted: i=1; AL+hErGuLW/ZwD9eiZm3BpwLnGHgT6pGRSZrb5vMvdvHXz1OcTviB89jS4GA4t+nnOJEGw+WVCZkhCDYQd/RUQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+VfsGGNpfKhX9MBMTnan/JndfLm4jEJuvxu2ErP7rN9RJmB1+j
	yb4dF2lzwKZ6vMosMdOL8s8bhTBVjhuYjqPu2ZHHYC1N3zDKuv/dza49
X-Gm-Gg: AZFdTZfWbkOQ5/v8cvMZgso03y2h8xga8o1FsQApcl+txBIFRoprjx1NWvtCZGSiuAn
	qNO4L39QHyoGV0/pujLRT4IpKF27a9xxmfXs/AewPkUYNi871cRJLO5DjMLKPCTxFCUThn5YyS3
	6cc/ScobZGUGOpPZlThjHac3jgSjVKMXbjUMv2fRUk3Ef/dTTGp2N9TS/P3mjb1YVtG7h1FDGXI
	oHj2/wL2m1LmofyzMZ5xm/2HXByBqp6sgzzJHNSf4cxufugIEHI7r3TbnwO/Zgi5KCcijrYJCbm
	C/CUViS/pUgpi8TSoI3hamAw6yRtttz3JdcBnRijTJ8vVf/k6ZB1maqOKngZgoE0c+seB2GlibC
	1QceMelmtEf1PXH/1mEe/YnTRVzvVh/a8Mt+WDXM782PFVnubX+kW3tAaX71l6j84hbBfutAE/x
	FYvwlUk1amkBTp6OKHN3vZrFkHh8KtLTcZ4uVyIhhPTCsCdGUAw/lVKCG7IvZoCNzgpIb/e6gqi
	8vaGC6xz83gNnhKnB26yXWvhauvP6QRSS4Koi755SiQkcE3LlSllOeoNrIgUFIv0GB9kY5zqfgP
	juMB2xIS9gA5ED1p2gCzxF+MGDZVuoigWmeoaVZjhIFhoSq2kYywfHAVtcQsynZk
X-Received: by 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr46137895e9.22.1796815536984;
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm5448295f8f.21.2026.12.09.03.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:25:36 -0800 (PST)
Date: Wed, 9 Dec 2026 11:25:35 +0000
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
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261209112535.1abd1229@pumpkin>
In-Reply-To: <20261208222408.67218-3-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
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

On Tue,  8 Dec 2026 14:23:33 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
> that doesn't fit makes seq_read_iter() free it and try again with twice
> the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
> smaller buffer it forces that overflow until the buffer has grown to
> PAGE_SIZE.
> 
> Let the opener set the size of the first buffer and have sysfs ask for
> PAGE_SIZE, so that the default can shrink without every sysfs read on
> 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> seq_preallocate(), the buffer is still allocated by the first read or
> seek, so sysfs files that are opened only for writing, or never read,
> don't pay for it.
> 
> Since the first allocation now uses m->size when it is set, clear it when
> growing the buffer fails.  Otherwise the next read would retry the size
> that just failed, even for a record that fits the default buffer, and
> fail again where it used to start over at PAGE_SIZE.

If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
code can go away for readers.
That would let a whole lot of 'slightly dubious' duplicated code
be deleted.

Once the buffer is allocated (by open for pre-alloc, or the first read
otherwise) it isn't freed until close - so it doesn't really make much
difference to the amount of kernel memory a user process can keep allocated.

David

> 
> No functional change intended.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c            | 32 ++++++++++++++++++++------------
>  fs/sysfs/file.c          | 10 ++++++++++
>  include/linux/seq_file.h | 15 +++++++++++++++
>  3 files changed, 45 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index a4644cdda7e646..f4acbb8f9f2d35 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -39,6 +39,14 @@ static void *seq_buf_alloc(unsigned long size)
>  	return kvmalloc(size, GFP_KERNEL_ACCOUNT);
>  }
>  
> +static char *seq_alloc_first_buf(struct seq_file *m)
> +{
> +	if (!m->size)
> +		m->size = PAGE_SIZE;
> +	m->buf = seq_buf_alloc(m->size);
> +	return m->buf;
> +}
> +
>  /**
>   *	seq_open -	initialize sequential file
>   *	@file: file we initialize
> @@ -99,11 +107,8 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	if (!offset)
>  		return 0;
>  
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			return -ENOMEM;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		return -ENOMEM;
>  	p = m->op->start(m, &m->index);
>  	while (p) {
>  		error = PTR_ERR(p);
> @@ -137,7 +142,11 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	kvfree(m->buf);
>  	m->count = 0;
>  	m->buf = seq_buf_alloc(m->size <<= 1);
> -	return !m->buf ? -ENOMEM : -EAGAIN;
> +	if (!m->buf) {
> +		m->size = 0;
> +		return -ENOMEM;
> +	}
> +	return -EAGAIN;
>  }
>  
>  /**
> @@ -207,11 +216,8 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  	}
>  
>  	/* grab buffer if we didn't have one */
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			goto Enomem;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		goto Enomem;
>  	// something left in the buffer - copy it out first
>  	if (m->count) {
>  		n = copy_to_iter(m->buf + m->from, m->count, iter);
> @@ -244,8 +250,10 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  		kvfree(m->buf);
>  		m->count = 0;
>  		m->buf = seq_buf_alloc(m->size <<= 1);
> -		if (!m->buf)
> +		if (!m->buf) {
> +			m->size = 0;
>  			goto Enomem;
> +		}
>  		p = m->op->start(m, &m->index);
>  	}
>  	// EOF or an error
> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 02b98c109bbd1b..52be3f93e02b40 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c
> @@ -79,6 +79,12 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
>  	return 0;
>  }
>  
> +static int sysfs_kf_seq_open(struct kernfs_open_file *of)
> +{
> +	seq_set_initial_size(of->seq_file, PAGE_SIZE);
> +	return 0;
> +}
> +
>  static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
>  				 size_t count, loff_t pos)
>  {
> @@ -224,6 +230,7 @@ static const struct kernfs_ops sysfs_file_kfops_empty = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  };
>  
> @@ -232,6 +239,7 @@ static const struct kernfs_ops sysfs_file_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  };
> @@ -253,6 +261,7 @@ static const struct kernfs_ops sysfs_prealloc_kfops_rw = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.no_splice	= true,
>  };
> @@ -263,6 +272,7 @@ static const struct kernfs_ops sysfs_no_splice_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  	.no_splice	= true,
> diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
> index 834daff48b7da9..a74415e75214af 100644
> --- a/include/linux/seq_file.h
> +++ b/include/linux/seq_file.h
> @@ -90,6 +90,21 @@ static inline void seq_commit(struct seq_file *m, int num)
>  	}
>  }
>  
> +/**
> + * seq_set_initial_size - set the size of the first buffer
> + * @m: the seq_file handle
> + * @size: buffer size in bytes
> + *
> + * For ->show() methods that want at least @size bytes of buffer from the
> + * start.  Call it from ->open().  The buffer is still allocated by the
> + * first read or seek.  No effect once the buffer has been allocated.
> + */
> +static inline void seq_set_initial_size(struct seq_file *m, size_t size)
> +{
> +	if (!m->buf)
> +		m->size = size;
> +}
> +
>  /**
>   * seq_setwidth - set padding width
>   * @m: the seq_file handle

