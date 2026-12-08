Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769754;
	b=kylTmSBe/z78vHM0oXNCLe1U1yH6HJkK99JEaBsk0M3jBJrrvjCs0QcDnBVzH1++92e6
	 Q3sN6ausfwn62jW9HFS3ORZneEq/pkJO8A6UkGuhh2DcXIv+gSKPy1XSpw7ikH82JVWEE
	 WMIacGZiEnu17nM5/FLxeQEQZnzmKsgR2eryecR7cn6xPT6lOLCwgE3Fv9y1KRQEmP+rB
	 gyS9lO8jR11UZbqRqsudXO48Y/QDGeaMisy///OBU+LNxASJ4hN1jRyUT3p4DdWh7F/0e
	 l8VBMIoMJy86rEXzX5OIFelOGFGQuF856HfysTXxioJQFp+bXH0zqbD6bNkmFd7xb1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769754;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kgberpxm1ehXhKPGqGOVSURGzDBWOXZBG33fz8f3tek=;
	b=s6Qd2HGbW0MOZmyCkgMQRqPiZxNpKLJ4wQ+r6sYuaUpgEIMEXioHr3h3pbdfGdjZ92AB
	 stJtXQP6Xwb+CqOeN0pIuWGO5h3UjpzcbjbXI4gCovkJrKSGSYUGY11fIE2lwO4WgsNIT
	 D0yL8xZMlZXJJwAum3WFu6MbWXySZiLtEbgfevHwY6jxEYcMYBC3JXN4dNXrIMiu24Xg+
	 GMfH97fKMTU0q+CGIOPpXfOLcohJVl+Qz7dbrVZRYZtYt/x2akeJXpPLs6P9Nx7NcXkN0
	 EAcLsyB8VSAP7deF7IATvCgYx62cRpluXJ9a+U0xIVipjy9r/qddS76hr6cbpHPo6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="KF/3za7g";
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3774606A333
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 22:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3774606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KF/3za7g
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gQVGEcgDEfFwq8OqDrHTaPE16fpyj4fAAUj8kxBNpTg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769751; v=1; x=1797374551;
 b=KF/3za7gmV8A8PsW0KfX2mA6Mys/YaYWQNUfjSfxQtH3yGt8OzxC6OqvD/e1bg5GbP3hbOIb
 jKu2vNW0VOdax1zWzFcNOsMW82TjsQgDgFPpWNrIsA+QZt1834/kF7NNJwMn4vQ3/LFmbqgyXAH
 IUM2AU7yDUXH2c1SdZXCIj+M=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ebd4020d1c47cbb4;
	Tue, 08 Dec 2026 22:42:31 +0000
X-Mizu-Trace-ID: ebd4020d1c47cbb4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:42:26 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org, ryan.roberts@arm.com
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <axiHbWpky_AGlM-B@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
> seq_file allocates a PAGE_SIZE buffer on the first read, so with 64K
> pages reading /proc/<pid>/stat or a cgroup file takes a 64K buffer, all
> zeroed with init_on_alloc.  On a 72-CPU arm64 host with 64K pages,
> 99.4% of the seq files closed in 10 seconds had returned less than 4K.
> 
> In a 64K-page KVM guest on such a host, the series makes an open, read
> and close of /proc/self/stat 15% faster (2840 to 2405 ns), of
> /proc/self/status 11% faster (3923 to 3480 ns) and of cgroup.stat 14%
> faster (3075 to 2638 ns).  Nearly all of that is the zeroing: with
> init_on_alloc=0 the difference is under 20 ns.

I remember someone from ARM (maybe Ryan Roberts) had a big series across the
kernel which converts PAGE_SIZE to SZ_4K for similar cases. Maybe someone needs
to push that work again.

