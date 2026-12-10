Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945276;
	b=XrRPLS+xww64lqL4TboY6oFwob8RsG0E2dsNVOEsM1DIkUooe++Gn7Zlv5sSChEMLh50
	 m0j5MvOMLNyJuj+Vd7SOlUhqcd9F6rkqMdRqTT+YGj6E/sfGNpOD+yQnDYfIhItJ+mlPt
	 52yWDjPBSNOOqMDUI24UnUKeKo+9XTP8NFN2OVJJ89vkR/HiprCkMWbX0v6vVlconp4ub
	 B04Cp+VlpcRfDl5sp6jd9C79XXSxsYw+HFL8u8GFDyGwy1deiV3AJ7W8749FGKzGSkg0w
	 uREITWgF0zGl+ZXYifWMEtKMx6dKlR7i7Ab3FtW8cHQjzr9Len2iOpynHttqmowD0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2tqmJTJuD0wrSo05ZR1Kmv3jyNTV1DTqx5Nzx40rMGI=;
	b=QhkuhaJA+x9s1bGeDrFb8RHv1O7NtgsbgWMMDStBWGo+72etrA8L+LOLPdX1Wugrm4Bg
	 c5R0P9t3zGagbRbRA+T767TEZzopXPqtV3ZWyw7vwJY83JCqKmuznCdm9ouTz/YZWWfZG
	 ciPqwyjDDfru7nmFUQ7/Vg6ONn7Yxu5pxJ0OgxPilnU+5jHDzxwBqloQHQytZAdEcn0DF
	 AF66cdUMEGiJXK4O+2ZysfzaLSQB3ruDKqNDaEh5dI3tgf+tygeS0oXTCb0mVnKORyr9M
	 PSC6T5tflPyweeA3g5uQCo3sIrLRMeErdnbQhH/j7M1qfe75DbcBI0SwpCTbm3HkqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC403606A31D
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 23:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC403606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zQYySqKDCMzYhy5b34UHwyEaKPo5W2y7FYgjsn3HBRI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796945268; v=1; x=1797550068;
 b=WWy0iSTe0/K4oNjZGOxhmVpopCVPkYXlZC7QQEOyyTZOpXClNDEu+k5Q1BFp8PJHiSC4blsa
 8kSF/BXeF/Vl6vsf8o6h9hDNSvd+J3V/mrZjFa4TDsLNe6ypLnXrczZJrSo+aRYgR8/CgFsp5uf
 YVXe0m/PykL/sf18EQdWqZG8=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3731109a462fc978;
	Thu, 10 Dec 2026 23:27:48 +0000
X-Mizu-Trace-ID: 3731109a462fc978
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 15:27:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>, Ian Kent <raven@themaw.net>, 
	Jori Koolstra <jkoolstra@xs4all.nl>, "T . J . Mercier" <tjmercier@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] kernfs: list directories without kernfs_rwsem
Message-ID: <axsySyCctqaVEBf2@linux.dev>
References: <20261204211034.3436390-1-shakeel.butt@linux.dev>
 <20261205010131.9a59b80224e5d8a74936c141@linux-foundation.org>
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
In-Reply-To: <20261205010131.9a59b80224e5d8a74936c141@linux-foundation.org>

On Sat, Dec 05, 2026 at 01:01:31AM -0800, Andrew Morton wrote:
> On Fri,  4 Dec 2026 13:10:29 -0800 Shakeel Butt <shakeel.butt@linux.dev> wrote:
> 

[...]

> For this series, thumbs up on A/B functionality/correctness testing:

Thanks for the testing.

[...]
 
> Not faster:
> 
> : On a stable cgroup directory with 2,048 children and one reader, the
> : three-patch kernel fell from 3,457 to 2,797 listings/s with a 128-byte
> : getdents64 buffer, a 19% loss.  With a 32 KiB buffer it fell from 6,090
> : to 5,025 listings/s, a 17% loss.  The earlier 4,096-child A/B run also
> : found a 19-23% slowdown.
> : 
> : The larger regression was in /sys/class/net with 1,001 devices hidden
> : in other namespaces.  With one reader and a 32 KiB buffer, throughput
> : fell from 85,008 to 24,595 listings/s, a 71% loss.  Across 1, 8, 32 and
> : 64 readers and both buffer sizes, B was 56-71% slower than A.  This is
> : consistent with the new walk searching the rbtree again for each hidden
> : entry.

It took sometime but I was able to reproduce this. I have to disable security
mitigations to reproduce this. Somehow the SRSO return thunk was slowing down
the previous code much more. I will fix in v2.

Shakeel
