Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769599;
	b=qZR3gOv9V7pJ5z+5Bel+T64+ZQg9TDDT+D9feo+lIOkGU+w2Ykig5uOVpKwpqbX1Ai7R
	 mzjKINZ8yx8DuYObHWoXak9YdtbAAlPByjFGfuzVfD/AwdfIkce7YXzQ5Fg1EYCZZoYfw
	 M0B+L6Tz9b3hUWXTvRGKAtWBEwKcxgD63vtu0YDaT/lnpwnjPyIrojNe1oDAvwJNOtk21
	 S7lneoFu5gau14WDQGJNONwPVM/6witBFFbnZ2r7OWVs7zbIopjgr6Ergeu/vmtWZh6pO
	 +tzKMeRxFzToJywaisD1vFQGpEyON6kdD7Qucjz/G5sH1PS5J0GidqsZ58UriUCoS6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769599;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XQzFerBU+OwmTlvmLp3+BTHAv1A+FTYx4Oa3eJ/x998=;
	b=2z6f1B9TZGo176DICRFdcQgs4tUI2UEIj58blKtYANWjtuGpugH/6HRHD1iu8wYudYNt
	 oBSDEYJJ4s/U59wVzDhrHlH2WAJKj+7CO0tRFCcRtowCCk0Ms/USVyuq2z+Byh+dgQfZ4
	 OVLbCcWIQT8WbzPfXwnTwtK6LucWFY+Mzl+TdZLJanKwCKxweM0V4NWdMv0GLfmmCyYCx
	 YUyf+mS11GN7xtaoyUat9diiRVN5XzJPqYaDVpfW5ApLvSZNnog2sH3HUc1s0/7/G2TG/
	 pWs0leIQDFHV2LkT0+gBWD6TGZKC+HxNhXD+be19lAt74mmWDy3w2CzRAXBndn2rDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN;
	arc=none smtp.remote-ip=91.218.175.144
Received: from mta0.migadu.com (out-144.mta0.migadu.com [91.218.175.144])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F8F606A32F
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=jZf9VGLwkXQtFsmo9UDeN3Jnc8WeFeEaMXMgBmpjVvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769596; v=1; x=1797374396;
 b=Wt29nqMNDATEkLevNN+batDWnDsPDnH6JNNEfBo8cE/IPvmI4EJOeIfl1sTJQ3iQCx+AMm3j
 7vyC10tM7YksKEncJVl/F2v0/azYg64OTI09k8jt/MAld6/Ylxfbg60qiuof3KCTRliWYkOlHu/
 txSf8HbGGe9AyQRCJW1xALS4=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4a4262bad550f542;
	Tue, 08 Dec 2026 22:39:56 +0000
X-Mizu-Trace-ID: 4a4262bad550f542
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:55 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <axiHJjqU_dFYG7x6@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-4-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:34PM -0800, Usama Arif wrote:
> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
