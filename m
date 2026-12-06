Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598415;
	b=U+lN81gngFvCC705XD2ZfVOawYvw094jmVMLDs1op3zNqQNxWb2Q/N6KrvZbBv8xf8TT
	 4Up4YT2D+KQg6wOY7hBjhl0TBzhLEcx2bLMLf9RLGiTgUvQuedgQ7/GiRENhKUJuSdGTn
	 t8k14xGmOjo/HPmI3BE+srYS2VK+pMAcOE9GQvbUoYD6mwA6SOne8xxsMr9/A9D1/H2MR
	 4GoqV50A69lr/OG3JZwu9YQ5nmYofiAwCDC1vLzxmxHQxOXnt76QlVczdoXHs1XsiMoe/
	 NuZHRv4BsmVgKxKvTooFzjpH6+g+J3pwSP24oE4VAPPFBwTtLad+MIyAlaffu+0Wv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2PWgyGBxa/d+lP467ZRpBg6LGyl0xn5Gg50q7BaSvf0=;
	b=YgckXGdZOj5Om9N8POud6d1esTu+WnHTexA9qP8G3qcbQt16uthBdoH88Rtiisph2s9H
	 BvW55M8Mcy7wCfQY8xPKX92+o8wlqPSgTWS8PGts6zDF8qvOE79Cku/jE/0+J0d/mfBXS
	 0sfj3NxcJyWRFF8IYpDbrxh0Z2svr5GJB0K7/jIR6pV4c6GSYM+/Hqz4kC+fc9Lesbe8G
	 a0NrfcKAlBHjIHPUHMPRJfE++/vWSBFe+ZCplGQ/s58JBFcjDhqFFpOCdZYk7HCNcHcFt
	 kXwcK4+Jw1RhrWZrSuRAzL7wR1Z59vPSXubwxuP6Y3EW1lBE7msPeFdkpcBh+9ReB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3gWcbo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAF4606A333;
	Sun,  6 Dec 2026 23:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3gWcbo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB6A1F0093B;
	Sun,  6 Dec 2026 23:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796598415;
	bh=2PWgyGBxa/d+lP467ZRpBg6LGyl0xn5Gg50q7BaSvf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N3gWcbo+IW28UsFqad4K6KLU/iWJaausE66cF1F8Nh2+pKuOA/RHWJANwszY31ANO
	 AnBhUSPiD2PdrgMiiqJdHlNStawTk1Uu19PvtmVoFU3QxAkOACRwy0e64FZVBTRNqg
	 7eD3S1diRySXdDpzkskWwcevoporFvAV2b/lxcR8=
Date: Mon, 7 Dec 2026 08:06:49 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Subject: Re: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject
 release on teardown
Message-ID: <2026120715-voting-smartness-8292@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>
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
In-Reply-To: <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>

On Sun, Dec 06, 2026 at 06:30:04PM +0100, Danilo Krummrich wrote:
> (Cc: driver-core)
> 
> On Sun Dec 6, 2026 at 6:22 PM CET, Ian Rogers wrote:
> > Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
> > let us know whether you prefer to Ack these for driver-core-next ahead
> > of v7.5-rc1 or take them via drm-next after v7.5-rc1.
> 
> (Since there is a series of patches of this kind, picking a random one.)
> 
> Except for the checkpatch.pl patch I think this should just wait for v7.5-rc1,
> taking all of those through driver core may create unnecessary conflicts.

Agreed, these are all very very old issues, there's no "rush" on them,
just submit them as normal to the respective subsystems/maintainers for
inclusion that way.

thanks,

greg k-h
