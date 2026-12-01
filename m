Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113924;
	b=AdRHGLdr9oiDY3Qc1vZmlZ2oLRWgHd3VK4/yjPymMDBxodXiPDL2b5L0tu1NoUceAely
	 39liyZ3CbWMaHrw67EBOiF3/EsNdHQgOphnw7IsgCK3su+A8U7hHZxBzxhVbo1BUofLbL
	 T3NODlrWHPBxSo7M4/6wD+pZkxIcsctlHWD4k4MorgKol4s9Ero1OZvraFMfMzMnty+zl
	 5rV5BoxMWsN3OIvQbsVXXcHicI+70J6CDj1LcYir72hP/+mw9gSFhtBFn9n420bb4QPnW
	 do87z5oMKrfRkK+XVU1x50gSQRIe51XkJbWAat0i7nvoqcdFVUqSi/HV87OomVgBFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113924;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TxtENzV6NqtXAxvJtf/Y2swWMaUYa9Wvb5/PCMmHcUc=;
	b=OsmpTaRRJfI/oASQNmzVkEauEVSL68hkhN0gYytslL3SGn9Caa0A0mOga+nhHn5ByV1b
	 0kIswFjkkrcLSpm48VD2ceMRulDl/a+Qg6YbZ8kjAQK6jq+TafCQHg0CWR23WdK1H2ml4
	 nzu6/Ng6GK8ek5JABo40Ri7wZobl6IuGemSJFNhUER0mNYhnVML6hlCzpuYycEUqAqH5L
	 cs8toiCWbh97Fg+covAj9/y5LptwRkVJoQ8Ca8jsE4DMezQf4UL3o0QlOtYKGDUHGbWLd
	 2BOW0c+7oTrSZFLxi36ZNYBdRTwIsdVEsNbdHwm6GAqKTC3LV/VJthZfeFqvX9RuLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJSrm1Lc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841D4606A31A;
	Tue,  1 Dec 2026 08:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJSrm1Lc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AA6A1F000C1;
	Tue,  1 Dec 2026 08:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113924;
	bh=TxtENzV6NqtXAxvJtf/Y2swWMaUYa9Wvb5/PCMmHcUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DJSrm1Lcpif+LjLTpMd6cAYGAH4foK6acuXy6b3foZBG4eVuh9P0OB1hKiUeZHdhp
	 Zst6DZpSaOals1QjLE/g+UHVMN5ROI/EtBW3HRn36OYfx/fnv2UjUa0pcddZovfYb3
	 rOINTr9zOE9c/e3MWQr+hJ5bB4rkIOwxmOixjPcKWoDRqg9YGdTnNKHJ/QXkaOFj3y
	 TBm7x/jtfzYBdQ7Fio+1IhSV+rsVhL8rjKuj31vCN/38mcS5TMVAkEkAcN1HV7SjgG
	 3fF764Y6mgBqqMsM5uoO9dZV77/r5YXO7fM9tJjXKOUJENjiKFWyfjsOyxjcP7WcxU
	 XO7Pu6vwNADxA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJHN-00000003bhB-1kFy;
	Tue, 01 Dec 2026 09:32:01 +0100
Date: Tue, 1 Dec 2026 09:32:01 +0100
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
Subject: Re: [PATCH 2/3] driver core: auxiliary: Annotate probe and id_table
 with __must_init
Message-ID: <aw6GAWUHACL8ZD2-@hovoldconsulting.com>
References: <20261130225340.96859-1-irogers@google.com>
 <20261130225340.96859-3-irogers@google.com>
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
In-Reply-To: <20261130225340.96859-3-irogers@google.com>

On Mon, Nov 30, 2026 at 02:53:39PM -0800, Ian Rogers wrote:
> __auxiliary_driver_register() rejects auxiliary_driver structures that
> omit probe or id_table with WARN_ON(!auxdrv->probe) and
> WARN_ON(!auxdrv->id_table), returning -EINVAL.

IIUC you can't drop the WARN_ON() yet and any superficial testing of the
driver (i.e. probing a device) will catch this. So there's not much to
be gained here either.

Johan
