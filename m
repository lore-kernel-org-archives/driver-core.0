Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267168;
	b=d0/kqamz4bkZCZej0rntw4/Kq+URbz0TZXiS96WIkHJsoNhFs3NLy1RrpxRQBA8hNfr6
	 DBhrldU3zA0+mFNrFrr2/mLBCCGZgajVbWMU9BH/YESL4WzyU+Z0IK4dE8YpDyUsFjCoO
	 uzP/97MtFDg2Fu9f0faDSBb3S5K/xQyYCSDuU7DBsJJ3KfOdB23Nk73FNNYyQsWlK23/X
	 jsIlXfvqdhbXtTWqKiC4bosKID9L6rn7sU3bZezYzpUzrahXKTUTjygHxwkhWLRkMavH5
	 mZBwX11EVkkeoGmO6v8yJpCA3lB40o/i7gxDx7tjfWUiaCM9GSMqTRbf3p1xaNc8CwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267168;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mYusrD3uElio2dQu11/wCGVTTFlxva9+zKvDTH6oNMM=;
	b=FZhhUeDR3kLI18jF6H2ZYcmp0c8Y7h4Ef+BRtpfIoDBzYY45mnkNOM9YWihBmcz7oB8i
	 eMQRWTTp66kT9JVKTFc/cbwwKI/0jGwxh+Y5yp7l0s7JzudmmYeovd4VY/y0OtplVARcE
	 bAdPqFFniPkYggr6akp73R+m1XI4yl9ZQTM8l7yksk1b29pb6/HVZHuUcy/tLEQodEmOA
	 GMJh8mlWGC+NLxkZMHZEb0E5bDwWA2nURgRiW7OIlby4Zim80jBuR36zDIjb9N8D1Iw3B
	 kj/qS2BWF35mYA7Tvx+GxqcV7UdfUWlytG8eHfQA7kl8btgfT4naRjkHHwScFryDBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.21
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3970606A32D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 16:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3970606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Mt9q1BhYpmiZ9Rx+iBLi4dZL2Pzbh6OWqA7v6tczAlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267166; v=1; x=1797871966;
 b=sTGY47XhC1tus6Jk1OEYAN/2QknzD5ecelFqL1kwDF8DbYn78ZZee/xDqsGCOhdGCSkM1385
 /OReRr9ILyrIBef3RGWQqMWj9YEfInA6G19WoFdx2BHEfvYFvBzm9COxlRR/7zpqADGDF1patNN
 G/4+yqsRoS8P+NdmnRv3xENk=
X-Envelope-To: driver-core@lists.linux.dev
Received: by mta12.migadu.com with ESMTPS id 43c03d95c99d6902;
	Mon, 14 Dec 2026 16:52:45 +0000
X-Mizu-Trace-ID: 43c03d95c99d6902
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: David Laight <david.laight.linux@gmail.com>,
	Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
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
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of PAGE_SIZE
Date: Mon, 14 Dec 2026 08:52:40 -0800
Message-ID: <20261214165242.3180345-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <2026121025-yield-irritable-e7ea@gregkh>
References: <20261208222408.67218-1-usama.arif@linux.dev> <20261208222408.67218-4-usama.arif@linux.dev> <20261210091812.3323044b@pumpkin> <2026121025-yield-irritable-e7ea@gregkh>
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

On Thu, Dec 10, 2026 at 11:11:11AM +0100, Greg KH wrote:
> On Thu, Dec 10, 2026 at 09:18:12AM +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:34 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >
> > > The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> > > 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> > > init_on_alloc, all of it gets zeroed.
> >
> > The sysfs code may well zero it as well.

It does, and that stays: sysfs_kf_seq_show() still clears the whole
PAGE_SIZE buffer before calling ->show().  The timings in the cover
letter are for /proc/self/stat, /proc/self/status and cgroup.stat,
none of which go through sysfs.

> >
> > [...]
> >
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

sysfs keeps its PAGE_SIZE buffer, so none of that changes.
sysfs_kf_seq_show() refuses any buffer smaller than PAGE_SIZE before
it calls the attribute's ->show(), so no ->show() or sysfs_emit() can
see less than PAGE_SIZE, whatever the seq_file default is.  The
fs/sysfs/file.c hunk in patch 2 keeps sysfs reads at the single
PAGE_SIZE allocation they do today.  Without it, a sysfs read on 64K
pages would first go through 4K, 8K, 16K and 32K buffers.  Outside
sysfs, nothing passes a seq_file buffer to sysfs_emit().

> Yeah, let's not go there please.  sysfs files are tied to PAGE_SIZE
> implicitly.  Let's not change that unless there is a real problem here
> that this is causing, which I don't see happening here.

Agreed, and the series isn't meant to change that.

What patch 3 changes is the default first buffer of the other seq
files: procfs, cgroup, debugfs and so on.  They already start at 4K on
x86 and on 4K-page arm64, and the buffer doubles when a record doesn't
fit.  A ->show() that can't cope with that is already broken on 4K
pages; patch 1 fixes xt_hashlimit's.

The point is the cost outside sysfs.  With 64K pages, every open and
read of /proc/<pid>/stat, status or a cgroup file allocates 64K, zeroed
with init_on_alloc, for a few hundred bytes of output, where a 4K-page
kernel allocates 4K.

Greg, would you be OK with the fs/sysfs/file.c hunk in patch 2 going
through the VFS tree?

Thanks,
Usama
