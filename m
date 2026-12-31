Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786595;
	b=IRnyb3FbqG8kX3tJMQB4F8Xa+iv2anDQlfeLD1XtzmYRXT5U2TFchLBv5QYubj+Gw7me
	 0/Ur6KHIvrIBs82MzxDtnzCasrNgR2NBLC4hWLAbOHc25CUcFPFQjf+pxOgrsUz3+wA5k
	 HgVDtF4hE2JyyP8ZjE8njzZ1cbwYnkpvKgBV0gPad7ORaxSZ2YACItzOoL1xsduV4Iw8x
	 Lh0VCQTS8xMvvzeIFgqC6jJyt4esutuxU/+9E4kLBOumdCsykUMFBvp+zHFC4VBNLlOmt
	 +CttWZpm7Kx4KVnS9Wt839i0RKgfMKz8c/GA3pUKnFAZr/8+r+oWgIx5ZJj1mREQCnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kHoMpW9JJdJE7qqcBF5lLjeQQ527U0VUFJ/e0ykk6N8=;
	b=Gm4CgSl4It4X+ub3ARHDEr7ULFPayD20K3AunvW+0DOpiTwuJthD58cCeuGqbe8T9Ib1
	 vKLRkrNeuGa+RWz/uTOXj3czeCeEeT4xdSkCzqN0PEXOsVuJHMIChcvB04lmoZccRMxj5
	 p8Me11ym55scC/B2K/9nbJATl3DI/BT5ZtIPjPP52q3RakvxmhcpAXIkd7XylSsStkWV7
	 japTlQ5PcSIPBLuK4Dx83ZYqDuKd5lWcJ3iSZXdj4aCGA+HPCG12aw0NLNx02Y1MDn4Dd
	 6pdQsCKH8nQgfoM8ifWGEiiT1RXXWrnc8yWCqEkiJxWX4pgrclzV6rvRwl7EbW3ix3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npqhocQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23186606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 06:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npqhocQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685041F000C4;
	Fri,  1 Jan 2027 06:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798786594;
	bh=kHoMpW9JJdJE7qqcBF5lLjeQQ527U0VUFJ/e0ykk6N8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=npqhocQlh2qvewYM1xHETkAwUAbc6xGqnC3v+0q7omKcmvMmJGiCrXJE4g7QURKeN
	 K4as1DRWwGpIFR4tUZE/0KKtCKyb9zJjijKtMqICoWSOGYLsUL70zs/Qr32BOSpKIV
	 dJmU5KEoNbX7PcAn3MZV0yQxADtURtP6QIxqNIDY=
Date: Thu, 31 Dec 2026 14:16:54 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>, Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: Re: [PATCH 2/2] firmware_loader: Fix recursive lock in
 dev_cache_fw_image()
Message-ID: <2026123148-copy-musky-4d8e@gregkh>
References: <2026123100-unfazed-wired-8397@gregkh>
 <20261231131152.84794-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261231131152.84794-1-ankitkhushwaha.linux@gmail.com>

On Thu, Dec 31, 2026 at 06:41:51PM +0530, Ankit Khushwaha wrote:
> Hi Greg,
> 
> On Thu, 31 Dec 2026 13:04:02 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> 
> > Why not unwind differently if the memory allocation fails and just abort
> > everything as obviously the system is hosed.
> > 
> 
> what about this apporach
> void dev_collect_fw_cache_entries(list_head)
> {
> 	devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
> 		    &fw_cache, dev_create_fw_entry, &list_head);
> }
> 
> cache_fw_image_for_each_dev(){
> dpm_for_each_dev(&list_head, dev_collect_fw_cache_entries)
> 
> /* dpm_list_mtx mutex released */
> schedule_fw_cache_entries(&list_head)
> }
> 
> it first iterates for dpm_list collect firmware cache entry name,
> then schedules to create firmware cache entry,
> now it doesn't matter whether memory allocation inside 
> async_schedule_node_domain() fails or not :)

Test it and see!
