Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267576;
	b=GJmGpXNUtrJEtxQIBQz6iO9mC80C5EuyCEcw6gleY83zNXMMrzWdMWibB1cRrWuXAoKJ
	 8Z33nvLP5jEltVnDyHAyWgC40kXlAQCc401qV06tSUXQQcLbw7UC9Pd7PjALdDlCpCIRm
	 1zQLBf7Szz69U6W5OSILnt2AiswRWgjvbBbsZyuLAOLzAr6gkrHua2MCLVvt9zW5sF60X
	 OVeY2hBpKXQVlBWJo0jUIwP0dbvCi0ZRHqQz3VT2tTyFDy9BT9nI6pWvCpePEyv2Lxa8S
	 ENPcT/ZQhMS2hRiOjGX1zzgjJb7HjjUoUjOTRQFbH1P+ijUEnZLXz2nngffq5aJ8zZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267576;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj4QDY2Jg2H1QmU/6dQToyKy3TeTDqB17kYkmf76TEk=;
	b=uQ4KNrY1MjIquT9x74sgKmrCYimzImidlxzydv64CigbE1b1WX6y19UeLcCQt2m1q20S
	 eFfus9T0gkVppLZ96T9zN49GVsaUyw91Jf27dAWfyORWmXSDUT9BOkl2DvFtfyEfxF0D6
	 TF/qFUnFNBDIoVMUDZ7h6DQbRJEU37mni+ROy+NEG7VXCHrHGPgoqw5dxfFmMllw71tk9
	 74GLLtK/Hq1obyxYlSlIE9nptLVC3Zkuh5wRkOkxq559z37iS9QJgl/NJolYomz/+Hbq5
	 Wye4b/C2oGPIitIdKgnDQco23760JjFCfJ+495vcBd9GzGEywyjC5+YndUwC2Zu8aIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3C0606A336
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3C0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wWup7qxz
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=m+tCJSGB353VtoqA+/FBS5XBsCX8J9FTCq3GsE3kvWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267573; v=1; x=1797872373;
 b=wWup7qxzhyLLq4WqyguzYXHg15fQnewK0/fewvBGLFiL0diWjbsJlO59NS4o/uJL2W8R+W5y
 dyHp5YsJBEPIXfW3WnKTt7vN6gF5GMC12EK47mQ7o2iO4T5duuS4lFsyb3T0qor3RXPxVZ0JtrJ
 LQCzLogOT/VnKpgmPSR62S/Q=
X-Envelope-To: driver-core@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id 3bd7935c75656fb6;
	Mon, 14 Dec 2026 16:59:33 +0000
X-Mizu-Trace-ID: 3bd7935c75656fb6
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: David Laight <david.laight.linux@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Date: Mon, 14 Dec 2026 08:58:50 -0800
Message-ID: <20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209112535.1abd1229@pumpkin>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-3-usama.arif@linux.dev> <20261209112535.1abd1229@pumpkin>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> On Tue,  8 Dec 2026 14:23:33 -0800
> Usama Arif <usama.arif@linux.dev> wrote:
>
> > Let the opener set the size of the first buffer and have sysfs ask for
> > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > seq_preallocate(), the buffer is still allocated by the first read or
> > seek, so sysfs files that are opened only for writing, or never read,
> > don't pay for it.
> >
> > [...]
>
> If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> code can go away for readers.
> That would let a whole lot of 'slightly dubious' duplicated code
> be deleted.

seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
->open for every open, including O_WRONLY ones, so an "echo foo >" to
most sysfs attributes goes through sysfs_kf_seq_open().  If it
allocated, each of those opens would also allocate a PAGE_SIZE read
buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
Today those opens allocate no read buffer.  Checking FMODE_READ would
avoid that, but for readers it only moves the same single allocation
from the first read to open, which is what seq_preallocate() does.

seq_preallocate() is in next, from Christian's procfs work.  Moving
kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
->prealloc was added so md's userspace metadata handler can write its
sysfs files without allocating.  Reads share that buffer only for
consistency, so the write side stays either way.

> Once the buffer is allocated (by open for pre-alloc, or the first read
> otherwise) it isn't freed until close - so it doesn't really make much
> difference to the amount of kernel memory a user process can keep allocated.

Right, the series doesn't try to change that bound.  What it changes
is the cost of each open and read: 64K allocated, and zeroed with
init_on_alloc, for files like /proc/<pid>/stat that return a few
hundred bytes. 

Thanks,
Usama
