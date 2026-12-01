Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114155;
	b=GL+T9vfppb3tNEXp/6egqgyLpDVCdsdoxfV0KDv1tSsouwfpIjaRsmbY3FXqApb75543
	 PGzM9sS5b6/CoiiQWwZKAdm0cog/gVDzffw7yTSusyv703PJ4/yi9T3aMTBIe6tnCD16F
	 jPaaV8eCPCs82BJZhxsJeLeYxCtqiFHDbQk0pwsAmMpGM2sXFMw63sj7I94VBmgVIh6lV
	 /QhRwI3eQWLQof8QejmrBrW6DO9OmgYUkRqScSwyMjcUGOaxqTkKFjlAs7VrolkY+BNiw
	 j/9BKIsfGrDUZbsLs87+7XXjcKwm769hZI7+LoM+/7NCJUj5sEDA1AjtnAmRuJ0Q7gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114155;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Iq/kc9nyGcArBtrGRBFnoJyRnCjWdC8i9t+Cc+TTds=;
	b=GbkSGSYOwsZRlbWmNRzX8gqjTqSIeONRTkntaLco3M55ysMjM14gYyrUIg9WoWfsmTNR
	 ACX5RuvhTRM2sBEcxL+lPmqKlL3Wv2IQjHzzx0tnl1CSUxEzG51b9jH8sDWSDbVf501Us
	 mOfm1lIt3ELJahq78fQ4ILcMdP7WqrT8Tc2i1XVRAnipC6PkQHatiWZigsNRCLJsOZ/da
	 Qzd+DIM+g/0VnN1dugwjfIehtts+5jpCGmgM6RREfjdoEaibsmJc5YbA/pD2CDaq4XFOT
	 q9cKsEmEFjMvfpYw5kBRH/+QwERFND/Bq/KfGEkt6HGwCRh3B3UcBoNmanXKe/18oRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdtp4K+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0781606A325;
	Tue,  1 Dec 2026 08:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdtp4K+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E500D1F00899;
	Tue,  1 Dec 2026 08:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114155;
	bh=2Iq/kc9nyGcArBtrGRBFnoJyRnCjWdC8i9t+Cc+TTds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gdtp4K+Meaj7Ai94GRPa2SfrjjAoxMP1SS053FNPPdcldRQEmcJQ5i8Dsnpwpg/5z
	 uTtfdDWRzriioFaLwHklu9FUnx6Ccuxnk7iqNvvrFluidDVZ4CeWluMv0CwyzaEbIu
	 CtRDIPeCVmQwa9wiYWJU5BE/20uA7fk9eDsjQGWgkHo6GuAnt0P9IswDQBfBOBwqLn
	 nayew3TlW6BjkS3DsNcAcnP865VBMhEThuYUu8w3rleS0svwfmtgkZxnY4SzMnB2rW
	 3kz90pWHPYkAwSoF1nlrNupfO7U3tWRvT9qWJR2rfNq4oJoKfpSeIEUEt3kiJqItyX
	 EfGdswooiRVPQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJL6-00000003blL-1NNf;
	Tue, 01 Dec 2026 09:35:52 +0100
Date: Tue, 1 Dec 2026 09:35:52 +0100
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
Subject: Re: [PATCH 3/3] firmware_loader: Annotate mandatory fw_upload_ops
 with __must_init
Message-ID: <aw6G6CQgLel_5j07@hovoldconsulting.com>
References: <20261130225340.96859-1-irogers@google.com>
 <20261130225340.96859-4-irogers@google.com>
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
In-Reply-To: <20261130225340.96859-4-irogers@google.com>

On Mon, Nov 30, 2026 at 02:53:40PM -0800, Ian Rogers wrote:
> firmware_upload_register() requires prepare, write, poll_complete, and
> cancel in struct fw_upload_ops and returns ERR_PTR(-EINVAL) if any are
> omitted.

And same here, as you cannot drop the sanity checks during registration
yet, even if I guess this may aid a developer while writing a driver a
tiny bit (i.e. before the first test run).

Johan
