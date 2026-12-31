Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718730;
	b=fdJp/CNSgmLiWC/RJghlOi7qB6gfKbJE8OulRWbagQ4J/UuZdCIy+bqdGAZaHeW0+9Uh
	 kUlhCWLv1cESkTzknBM7Q0AB3t5pu1tP4gFXNuDXvRlRYLnQzB+ENI184IYFtUZ968CK+
	 rhkJRIBJk4TpQ52yR5edZIDZoLK/SZqgB8YZSQe2W14+JMWgXLg3kqHxNN+P7COqActHn
	 mQH2fVgzniI+cox5rzbOgjmKLcagq2T+HORvap5Avp3Lawb7DtUXrOAbPWeqOUaRl4got
	 2IHNjY7qGaaFMyl4PpkN1sqQigKnwJ8to6j+8fO6PjnKXZ0A9hakoa8fPI9JlOIzmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718730;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hmAHEibjVWKx+Q4rzxZabtdwo/IOZY8vL1W72cIO1Ow=;
	b=L83i2RUk4fsUhM4QYtCLJws4EXa0sMPz+/a5bzm86eglN+pPr3bNwsKx9TLTT7s39xuR
	 vFrvWsv+4pNoHJsSxrssJewytMLxHa7QCjn7B2CgUjuS5HA0ikOWzmiObehvqdEdoKD5s
	 hUyoRlL83SAHrvCsmUuSFthYXPh0VBoKaG4j48+Us4tri3ux9GLXnDiXRPB+qItZOgfiG
	 GrszGgZZrQIV3AdYvxnu2Eqy4UqO8tBjsllaWkVpFwRAtb0Kvlegi3bz3XAWlZs7Asw83
	 4rQZ21x3H8ZmltZD2azIpg23bmAeNPfvXpHMuyYHwggcnhPH48+aPrcEOkCKzscTLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Apiw42qv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045DB606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Apiw42qv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEEB1F000DB;
	Thu, 31 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798718729;
	bh=hmAHEibjVWKx+Q4rzxZabtdwo/IOZY8vL1W72cIO1Ow=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Apiw42qvYh28WEpxamyWmFGoq9/Fx8TzqfujBAc7YIcuqiua63+INVo5UhkKkMxOG
	 1LyKGKcHH6BY7pP/vv0H3cXoTLNNPYQYzkzUen303WgK2bINWgcxQ+QBtdB6q+vqBn
	 +1d+olOq2cfYHTUf74ILKcF/UsDREYaQaH/8wo0g=
Date: Thu, 31 Dec 2026 13:04:02 +0100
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
Message-ID: <2026123100-unfazed-wired-8397@gregkh>
References: <2026123150-dehydrate-litigator-ed08@gregkh>
 <20261231103633.53197-1-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261231103633.53197-1-ankitkhushwaha.linux@gmail.com>

On Thu, Dec 31, 2026 at 04:06:28PM +0530, Ankit Khushwaha wrote:
> Hi Greg,
> On Thu, 31 Dec 2026 09:54:03 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
> 
> > 
> > Is that a real use case?  Or a pathalogical one caused only by
> > misbehaving root?
> 
> this bug triggers when memory allocation inside async_schedule_node_domain
> fails,

So not a real thing :)

> and then it does firmware caching in caller's context instead of
> scheduling asynchronously, causing deadlock.

Why not unwind differently if the memory allocation fails and just abort
everything as obviously the system is hosed.

thanks,

greg k-h
