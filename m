Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283223;
	b=qB1gCF8r+bsBaEQEQoyOPwYph7D2CEUHJnvfyIJS0DudDD1QwedheyaO9b4rt9kMkpTn
	 KWIyRw26/IC3lsWnb8Gfm6m9fIdYgiJii6bor4IboZEP6d0mvMBrY10GyqSVAeXF+cXB0
	 3hK9qdrVLhBgyC/qV8oHrGLTCk2ZpByItUmvlswM4fqj2C7m1pA7kkkFB8E9lB1lpYN8X
	 yHDLFHrPgQFwJhCa1sNRM+vOziIgzupC2/d9hl5u5MW5dh0yi8oq9NNF2S917khKIEKbw
	 Q3N3tlWkzJTkamCbkWRdfRl4OegmKL27MCpABRsRVeH7Fge1ZbDf6g/ylAVIQ2OkXCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
	b=tuRsilP8iOrHPPCy8VdY7TRxthQ1lTKCTMFvYFB/0s5YUJmH3nJxh0QkuzcbWduIM1Zc
	 azgMEwDzc4daV/bwCWXMogMadGLw12I5EqHzFMzfuc4vYFt5RAeOdOHGQHj5KAiIWazDs
	 fuJE2pYwAEyawzGHTCqP5cewOfoycBs9jZGqYxhACTdqMUcWPWMhIkd2ZJhZpdQnaKOXP
	 A/WlscbCwzAEOLXhDbPVDj0mMs7i2sSIUg0bgEZgMeeFjtVkbSAKF5JX2cW6zwK5V2LKW
	 Guv52+zpfIRuP2+pZscwNi6p+pgABiAVaHxIq+WaI5VLrfCDJpop+KHL/qj6PqvTZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e54qZzMC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451DE606A324
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 21:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451DE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e54qZzMC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so744095e9.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 13:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283222; x=1797888022; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=e54qZzMCRXY5me1yEOCY3Bs7E3lYQttzy2FXFyqjPFPosBF++NiWFP08gA2MzwjTsf
         MizUgkpeY4bBvDOmil59eUZm//3B1rAoelRtTkJWuLUnKgvY/ymYzt4C16rsMP/9qGmi
         rw8viX3dmPwb0+y19DFeMtDy51HzNY5zb1LRhbFsJcJMCK7QfO9tEdw0kR+wBL+NfSGs
         CGxpZ95r0OQXr0Brwt2upSZWSXqMbhrgkeDfUTCx+iq4g7A8muFlyxgJ+amiqMxRB7x1
         hjIidRWagelr0dsISPfOXlky//L5A9+ftU3wYDfXKsHWfotWweV7TcVw6/QElogOJZpx
         KTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283222; x=1797888022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=nqy3Q8oE+iWEW65xy9IXW6490lQHdqtvyAnWCV5ByPUxsA8hym+eofyvJpzoR3Opt5
         noR8evaIoSl2TRqvXzzNngdSORZPbjJbWLTkbVzQn2SOP4pJrSfn5i+Dt2MzBD+j8tAo
         7bKvxO4+sh1O0S0nxIfjrbEjmzPzhjZ+rrez4YFjSZJh8PCrvRPpn9hC4UHrqwb+aWff
         0optu+Q07DgvThg1GiP3pU6YgkbyXUxfKeW8aB2bw0Bf6GIjSWF+SaMfo0JFUVoGJHZv
         wo2LR9g2f4GViBhtfFi+u6TjxpnOIHsB2D/ka/GVy6Mz+4OjSlXslcpb5LbwJnwnK8FK
         9RaQ==
X-Forwarded-Encrypted: i=1; AL+hErF+rYdghGqyNWzqgJXD9pzTpZ8vND/rSxHIcOLQlEtDofhRFt0zoSVijMvPLU9W4pWpXjXAua9FWjyiwg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9yyO8s9VBo6zssTYDJrO6f0ap8vRkNF86yjXe+i+LyvB2y3RoH
	pGY3tliTZYvbD0zShL41AEpPmQGPj/DbQzUXo4nWrMrs4eMnvirg3Ril
X-Gm-Gg: AZFdTZdQGURAVqFiDmtJtUYHq/LxjTLbNZQZ1OefO95TGffL4e1sx2Yv8MFBrynJhWO
	YANG0bXpA7exfQkvGufPYSMp4guCaRDqsB5+ZrHlYGbEJlqoPgXViwz6Xlf0FcmKlkP4W8GLysD
	PhwvV3OzffF9UcPEkm0+8rrUDANEYiOSjBcLN+y0S+9z7+AB7dayqlToGJFeQjWMVAPvlDFVie+
	CnuHcRRukviqrgA9Wh76F87VNXMoxFsCVKzX0jvW+YEzyBFruYG5DQ+4mQ0xWtYglvlf7rb/+Dy
	6DIpMGgqiF32rujV5/xJUTMqKvRLQhpcJSOgjblYLRV1wWZfBm/0Dhy4ECO2Z+UBh8wbW3R9+Uh
	j1jj/fk5KEh9wIR/V1qR3x6dMqbJBJRU1hAgwHMIguzyISPM1mIDszpcTRsvbDheUbbs5YxeRP9
	PmTJCiu/SWdJU6ibRxBH7ubumShKuJsKoLnL3K/2m8Arc6z9opkQHmEKTZubwswCkEdXkcvKPNn
	ev5fzxyhwDVezfNdSifesFGHAKB5M1kZEf8smq2qcrNWAh1oHEtjZfXEVnIfA9dDoMPoFTZohlg
	q4F/LzsKUGZsHsUh7r7Y81XPUIHH8nZXpM2hPIKFEe7ZzFf/FzDezrYEA43yc8dlwQ==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr125804635e9.20.1797283221198;
        Mon, 14 Dec 2026 13:20:21 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm24967075e9.6.2026.12.14.13.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:20 -0800 (PST)
Date: Mon, 14 Dec 2026 21:20:19 +0000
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
Message-ID: <20261214212019.596f77d8@pumpkin>
In-Reply-To: <20261214165931.3288986-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
	<20261209112535.1abd1229@pumpkin>
	<20261214165931.3288986-1-usama.arif@linux.dev>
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

On Mon, 14 Dec 2026 08:58:50 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:33 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >  
> > > Let the opener set the size of the first buffer and have sysfs ask for
> > > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > > seq_preallocate(), the buffer is still allocated by the first read or
> > > seek, so sysfs files that are opened only for writing, or never read,
> > > don't pay for it.
> > >
> > > [...]  
> >
> > If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> > code can go away for readers.
> > That would let a whole lot of 'slightly dubious' duplicated code
> > be deleted.  
> 
> seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
> ->open for every open, including O_WRONLY ones, so an "echo foo >" to  
> most sysfs attributes goes through sysfs_kf_seq_open().  If it
> allocated, each of those opens would also allocate a PAGE_SIZE read
> buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
> Today those opens allocate no read buffer.  Checking FMODE_READ would
> avoid that, but for readers it only moves the same single allocation
> from the first read to open, which is what seq_preallocate() does.
> 
> seq_preallocate() is in next, from Christian's procfs work.  Moving
> kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
> ->prealloc was added so md's userspace metadata handler can write its  
> sysfs files without allocating.  Reads share that buffer only for
> consistency, so the write side stays either way.

Wasn't the write-side buffer size and allocate added earlier.
I thought the pre-alloc was done for reads and always (currently) uses
the default buffer size (probably explicitly).

In any case being able to request the buffer be allocated would solve
the problem the prealloc code fixed without requiring a separate interface.
(But I haven't tried to code it.) 

Maybe I need to re-read the code - especially if there are changes in 'next'.
I had some ideas to make it all a bit more 'driver friendly'.
It particular auto-removing trailing list separators and adding a final '\n'.
But annoyingly I found one place that puts binary data through path that
usually uses sysfs_emit().

David 

> 
> > Once the buffer is allocated (by open for pre-alloc, or the first read
> > otherwise) it isn't freed until close - so it doesn't really make much
> > difference to the amount of kernel memory a user process can keep allocated.  
> 
> Right, the series doesn't try to change that bound.  What it changes
> is the cost of each open and read: 64K allocated, and zeroed with
> init_on_alloc, for files like /proc/<pid>/stat that return a few
> hundred bytes. 
> 
> Thanks,
> Usama

