Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895013;
	b=SQ6wie79TRU73P4nTV+3eT4XL3Z06/9w7vToYNrCdqhIM2uIrAVjz0dFdkdpCQrqurJt
	 qFpuf0wZZda3fZobVnH2wLvfgH5V7iB3b7nKYHJQxcMoKnQtXqaYJacRmeALB2t+m9xUF
	 ubkLER7vU2cHk2fhvrmjcDPnEFPS4gLNuYIW7XnojOCyD0IJ9Z5/TpOEzNkSsneU0fc64
	 FbUnQtY8T6gh//+Q4032Os1NlG1iRFEut3yjebllFcpI5JiOj6h/+w+hSCXWz53jg+3iW
	 dzXb6O7YHfnnXdOXpRTTnfF1Au6xie3cdnzMaRwxQbsFhNfmSZEFQIPbFgmfzeIey5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
	b=hSICcjuq1Y4w6hJp0Xsz62H7erQd1nuFd4qrVkWqGTLhtglRsTZEQ8DS93QUll5L/V52
	 2IwDkeEoRdRReICPtiPhwh3MzF5IJfSJybKYUz+9Gegz6QVl0GqblL8zkC1PvwPOtjYZO
	 ZoH8QPmDjMpWVRqSLuZ2T1ummYSgGulIblDqNiBNE/nrVjjpuRe1o6flIxam71xRzzEHz
	 7GWBHwfY6Yn37Jr7CFROCzhPHP8ZRKz0OVxyPgfqU69yNXBd8E79vpfWcJVlTXvYuQKpl
	 Uu4KwV1GclF2uAqPem5fswns98+A+Co2w//iHNjSKRDFV+cE8+nBbwPhWxJ9QjoXofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyWV8U2U;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28FD606A329
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyWV8U2U
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so1110786f8f.1
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 01:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895011; x=1797499811; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
        b=HyWV8U2U8SSVU/f9gYoVfW0imSJ1xycAq5QfVAvuvcUOjCitMMdFI1/wPzb74BlEoT
         WHYqgojFjEKUayEurrsjJO0lGpUwpDJpV01xMtCAcM0YEjvpDrBe/QqQNAcv0pysiov/
         AUAz/xVB3BHdC0HZfO6x1EMSME9J9lbDqdHpDs+FfO9vBlBIbGWiHP/2igTpW5T8aOKd
         gAcHSdiA8S4NsqurPCpp+FDnWpNj9u2lfTX/BD/gZ3FRJpuz9VfD7ttRaaqDsH5bkzII
         uiVluaIter72TabjU51iipB0Orj9EFeuV1yG7gbh8N7Bp+e/CuaJf7Ve118quLvk7qAN
         JGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895011; x=1797499811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
        b=oMfUnrAMwDoGD4+L293AFgJ5Z53oVa18q7WYG36ZUui+0NvYMCx6k3ELUtRR+Cxupj
         1zRIwPOXJviDQi9Rm6yi5QQpOAZAULRPUHOKV6+iirkf/m8SJ/A/KCAjhUoYR6X4Fb1d
         5Rkt557Iops+nbtRnFFdGlD4F16tOuH4Gno7H8beVNL/nuQzHsZKmAu6RAtldlN62FhM
         oBJB+y3NvEfUOSchZ8zln2H6Ne+siIo9IW42LA7Lh6QHRbJKxucc85MGJdhsJnRCMy9T
         TAbduX1Sf0vsmTrdebMXUHQZAhpHRv9NSTxpOIPTzSFWrqx1af+n4leuMx0eu//3K5sd
         B35A==
X-Forwarded-Encrypted: i=1; AL+hErH0pQuSuQx3Yq3tJjlaNOGq7AT7feeb1e+s0Nc7ncH2sqiUtk61s42VekvyY3NtuTEhTAnqPhjt7BU3DQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFKB2jfiBYPCEDftj69PpN5REXXgIU4DTeB2NJKI1EjJV6oWn/z
	bsCBckFIse/+bmEe04rP57eVQ6e13nXlvff7zurWJeN+XRVq4tSdEiFw
X-Gm-Gg: AZFdTZdg0SdP66Vp/M1ouBLCfs3SjqqCtRfb+fsvCgcsSlSzwKtNbtA6JmY+kAgNhwB
	y3jkJwEErgzs4wuiY1AE8rOYlwaG9AOenGRqIyC9I4hV5umM1Cc68583zk2NdbYc2MrDY7AcHnV
	yKNUgO3IdzFG5stSCEGJ5QVDj8cQAQas3wa59dWHN463wybyC2o3PdFfBSed4xUXAEFPCcUzoOQ
	CyPlG16FdCqSJE6mlEvscXF/1Cq1bInOc9gghbrZ34qYGpuZSxFQb4HLuIoQlF1bHz5cRdOdrU2
	/F8EplwYPSKapRRMkI1gXTnCTx4jHl/2KHmqY8vLikCisA7DkcqMGaPzZ7V3FaGUPairLq0glEk
	nTVO7Kb/CXRLvWaDxzo5QRDM0WKg/HujMNVChHRYJaD+I82e5RYnFhdcxod0EJpmLMLvXdOEnUV
	pAwcM5t/kmK5QM+C+kpl56Sgp9R8jIePA763J4nZyShyuGXLmgZ7Kg1agD3kV08Vpn3kkTmSmhm
	NiC0g7h40Mp67zAwASCfPzwXPuMGA69XzCDSuebjokn/kXNVK0OslgzLQEe0Qrg0UwNhWm+0oQm
	eYHBkttzQ2ACLbteI+d6GSNpyMy/A2EzcUHLmkg7QNuEXoF1sZ5L88yW968JHsqRIA==
X-Received: by 2002:a05:6000:4509:b0:4dd:f692:abfa with SMTP id ffacd0b85a97d-4e03fc98d1dmr6506491f8f.7.1796895010732;
        Thu, 10 Dec 2026 01:30:10 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6626168f8f.15.2026.12.10.01.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:30:10 -0800 (PST)
Date: Thu, 10 Dec 2026 09:30:08 +0000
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
Message-ID: <20261210093008.759315d3@pumpkin>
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

seq_printf() could try to allocate a larger buffer before calling
vsnprintf() if there is unlikely to be enough space for the output.
I'd guess that most seq_printf() output less than 80 chars, so maybe 100?
Or make seq_printf() be a #define with a loop so that the real function
can return -EAGAIN to request a retry of the write having allocated
a larger buffer.
Clearly the allocate can't sleep so you still need the outer retry as
a fallback, but it will work most of the time.
You might need a list of buffers - yes I know the code is complicated
already.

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

Aren't all reads of the same device likely to be the same length?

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

