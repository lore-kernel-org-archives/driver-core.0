Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113591;
	b=KLP1cvqdK+k0SaxfmHvBqAjlpQlSaPPdTTUHCAuxM5nYtk1/wbBn+9VNmzPhpSnQyMba
	 fA+BFmkV4qd89nr2N6xUOjjPvfl5JZQUTeZGqSGWSMNd4NHJx+6q1Dcuo4Rtj4FMJ8FZf
	 /o0eSO9dIE8Molga6qLq2TXRgrmhbulPXOnwrk07PT96FhphY94zK0/CwPEOUE0Chkn+d
	 NUzci9yF/WZFdQvaW82JjIGEKKmLa/roxxMPlXvv0GkG/xCEFkaPlWYVKbkdfOBSCZqsm
	 O8tLGrGWZ+mMmfX8/ShX/d4hdiyVvNfAKwxJ31J8L/LQ8gTyOBZaNZUPH2IkMP2ncvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113591;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ht9yFZWMCMrDSvc4dPx2Rr3cSvTfwRk2JmViHB13VMQ=;
	b=RCx4Fd8EOXF9zwEO5g0xWl4LfhuVIpSSae+NXPXzy3pF3eouhEm19M7jjrCgxNiPH0L1
	 3rYj2HOQW2wriKtY2/Dgt+gFoKI4WnUJbbYOFP1znprFGsORByJSkZJEUDbns6XiWqfrS
	 gfhJy7NKtWJMm5UMUSdLWDCswprVZ5gTGfgRN0JfPx647YS8xNTiD4ayZEdzzX/5dteh0
	 5/x4gjfEji07rfwlVggyJ7AoJAsXNm2azVgSFIe5X6OlTQIGuvn9oxw1mpkfbGsGqgSrD
	 Ebs/MyX9m2WA1IrQcZ1RMWywQ4O5c2igs/2218oR/aAmkXhLrKXucvhVCu+K7hvDhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QpQNm/E2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91281606A31A;
	Tue,  1 Dec 2026 08:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpQNm/E2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28D31F00898;
	Tue,  1 Dec 2026 08:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113590;
	bh=ht9yFZWMCMrDSvc4dPx2Rr3cSvTfwRk2JmViHB13VMQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QpQNm/E2kPzyqpUSBGynkkTvoW3MDDeMOp+NVVIof3YnkeTMPA9RtalRBcvOMcTCj
	 V7B86J8DYKfRql3bj+gUfGX7G151DUdFJdariY0OZebJcxrTQ+OhtlvCOt1oI7HuPo
	 zeADctyDjs1o7+ZxvkwKA5XYfz1ZUcWZBBLaZyn+FJKFAtLJ2HICGwmXUEHQh989jy
	 qQcm14xwcOd8GLh/I6UzSAnSaLGr4JBPcpouqz6bJyGvp+NvBnZBcljN5RspTkPO7Q
	 mSBhVcBZIq1fLzeMgA8EU/Pc4IAU8e5aCbR5w+urOdx5pliE+BBnwAOczi7K2TWkzf
	 L3V8OCYf7rd0g==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJBz-00000003bcL-3AwN;
	Tue, 01 Dec 2026 09:26:27 +0100
Date: Tue, 1 Dec 2026 09:26:27 +0100
From: Johan Hovold <johan@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Dave Ertman <david.m.ertman@intel.com>,
	Ira Weiny <iweiny@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of
 class and bus_type name
Message-ID: <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
References: <20261130225340.96859-1-irogers@google.com>
 <20261130225340.96859-2-irogers@google.com>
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
In-Reply-To: <20261130225340.96859-2-irogers@google.com>

On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> class_register() and bus_register() pass .name to kobject_set_name() to
> register the subsystem kset in sysfs, which fails with -ENOMEM if .name
> is NULL.
> 
> Annotate .name on struct class and struct bus_type with __must_init so
> missing names are caught at compile time.

I don't see the point in doing this as any superficial testing
(i.e. registering the bus or class) will catch this.

Johan
