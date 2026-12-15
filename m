Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338453;
	b=FgHvDd5OyM3nsWtDg8Z+PbUt3oIPjMj/YB0gldrNXhr8LvzAXmZhC6frZQnFBwg7N8CQ
	 wWyJFmbR/hl7EQZVsXJlfy7qcqsuSTIVfauC5ySDJL43uRb0YV3M7VbEBTNp6CmAR5RLz
	 Pczi1IAfma7M56FzVCdNd3mxHFGjcCC6JMr0nMnFB8yFMU49odJt8pxJxVg2EIz4dlcqa
	 /LLbWK1m76DWQ6sG9ywwV3g5h2DjM2Rsn1SuszbhctmWHZzyvCdqKQuYqSQfJL2hL3GyR
	 kAZViG3pXdVhL1sct71WPjY6S9lub2DUulfcj7jP9Qs25cYhKsH14zgMVHwQh7JhtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338453;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Status:X-Spam-Checker-Version;
	bh=S/B8ah76mSLbJPCgU4pYVIANEWQrtl5LhPWEQH7id3A=;
	b=aXp2eMF2uWX3On8VY2vQ5kOuxyGrlth5PBmQjunSuD8yYJOG9u32O5LoRzimB4WuyrSo
	 nTxIxBc+N55zrxY61bdcy16YJOU7ZraiDyu0MUwGjvLlEUqJkUYQUlYtfzwGzHjVbvtXc
	 ts+gZhwh6Z/FEarQkyJ5os+SGKQLmVeoSixv2wytZBUXpwhRxIlhqgaMaFRLddP5DoRsk
	 juASbKClZ997C6BOTDL4KbBUPmgjGF/+xd0Hr6bZtkkWWQfoSLBxds1z3u39ya734bqYN
	 CYAfeZgvM851MXcKiGPR1tTJtL1CNHsGP/SpQ3+heFpkczrPAUgxb7sMGFNSlYxrUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WNcsC5fJ;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 345A0606A31F
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 12:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=WNcsC5fJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1797338449;
	bh=S/B8ah76mSLbJPCgU4pYVIANEWQrtl5LhPWEQH7id3A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WNcsC5fJq21jGa2zG7R0Sq2p5Gc/A0xE9Dcn+gB7ElqzboFoqGAyuTVikpYMgtQED
	 z+lhnAlzztLBDX/D7FpyFyLGddW8ftV+6VqubPnITfaQATxjr+hcTM1x3ABXRggkRT
	 1DElGkP/rBNpMzJnpjZ9j24JXYYQna+vgoyv+1aKhv3plerq+ns386S5pr+8JAre1g
	 KwBkrfwEiJoLbAUcjx49jyhbendJKtjFDthhykEWqXfF1Y15GxCtFiBHoLLCN9ceuv
	 2O9/JQRo1mwZbNUP+02Tuj48p8RleipKD4W46ZkRWQJa63/1+rk8s7oVrtC5tNP4wY
	 uhVef45a6Fxdg==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 6F45860074;
	Tue, 15 Dec 2026 13:40:49 +0100 (CET)
Date: Tue, 15 Dec 2026 13:40:46 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>, Al Viro <viro@zeniv.linux.org.uk>,
	jack@suse.cz, gregkh@linuxfoundation.org, rafael@kernel.org,
	dakr@kernel.org, johan@kernel.org, fw@strlen.de, phil@nwl.cc,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	hawk@kernel.org, linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, riel@surriel.com,
	shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
	harry@kernel.org
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <ayE1TgVDXfZbfGkv@chamomile>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>

On Tue, Dec 15, 2026 at 01:30:21PM +0100, Christian Brauner wrote:
> On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
> > Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
> > instead of letting the buffer grow once a hash bucket prints more than
> > the first buffer.  That already happens at 4K with 4K pages, and would
> > happen at 4K everywhere after patch 3.  It can go through the netfilter
> > tree, as long as it lands before patch 3.
> 
> I think 1/3 could go through netfilter right away? That seems like a bug that
> should be fixed.

I guess this is a LLM finding, ie, noone has hit in production is spurious
EPERM, then I'm inclined to follow nf-next for this patch.

> > Patch 2 lets the opener choose the first buffer size and has sysfs ask
> > for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
> > default first buffer for the rest, as kernels with 4K pages already do;
> > larger records grow the buffer by doubling, as they do there.  Patches 2
> > and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
> > from vfs-7.5.kernfs.
> 
> It's pretty late in the cycle so I'm going to put this onto vfs-7.6.seqfile.
> You don't need to resend unless there's any big disagreement.
