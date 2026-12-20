Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809157;
	b=tWdp0DtKl+uYDYywQOwr3oy6arQ5FaTITfe/7b4TN/3RWCUXTa83RFY+63PRY63kcFtk
	 BRRGnKsW3270RIL+J8zXSYfVI90yVfQvyKXzYRsWguFRcecmaPezhV+uT7u7ADdABPaxr
	 tX+aWAnvJJcyt1Bu9lPabXXGgchDZk71MjJggaktkRL4Y+txtrUFcXCRvhDyhUcYZ6XN4
	 bQJsoiLNuQhxHjNRgQg5oB34jv58MTXAGHqY168Rz0tLh0HFOyJkyQxAtdwbFhLPtRWlR
	 naY47AEI4/Sojxw5SkA/hdeHsIwBmrJBOa0VAxkIGNt38ivaZbmXwdlNa2xx9OO1EnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809157;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=CqyI3oK5x2MdBkOenEm99U5YaD/8EXkGLRYalOo9NFM=;
	b=iknZ+OOZeF/RiISgkiipY8l9aSXmtpVxR+tDu7YeCAUP5WDx+ZPUal+B8fuznmrhRcD+
	 OEty3ALj/DUy+6QaIZIadcbV5dPDyfujYZsL9oYD6945q+H9Hntoel8lcC5dpmFQaYQes
	 iLFfpAF79Fo9incbUHPDes+9GnS/q316xPpOfIXYPy7lFbliUtQhrFJRlBJt68nNcyMyc
	 qA5gPaJtgomeN5NLikk5UZwGIDDPqT0GwldLKQioQo7/5Fp1J0fRgMRp/KkPGNTtAHHR3
	 g9fvLBzsqEyx2PLFycqYerA2EiOsoSWMrDNh+uXbdfY8GkEfVA7ERHXEij3SJSf2ezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orSu5C4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A90606A31A;
	Sun, 20 Dec 2026 23:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orSu5C4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97EA1F000D9;
	Sun, 20 Dec 2026 23:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809157;
	bh=CqyI3oK5x2MdBkOenEm99U5YaD/8EXkGLRYalOo9NFM=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=orSu5C4ZV005SRaB/nPmOPGB5xP2131K2hoH4jeR9mdNTiS1lKd9183XIKCHM7MsI
	 WtZgdtC3SKehiFRBVEs3O7NURfigglJT292775MQnKE134Pj5k/5lwVW4hQI/CsFQZ
	 Ubt/RXv5KgoU60vALyK1vge1+EoeUiHu9g1fgluU0Sve5IVlnlkjZoCiArKBnl0ikp
	 NhmhLF1SAceAaO0YM23EPD4g1Oeh/rppUei5IERjPNu2c0hxGLJILS0TMc4s22nr2a
	 GXP4+FIsFVziDuvY619KCfRgolmWFMcQKaaIfQEJEj4/oXeg4z1oqbsMouzMCDTLzP
	 1bC4MMq2w3v0g==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 00:25:55 +0100
Message-Id: <DNPY5O975D8L.1T99JM01EV51Q@kernel.org>
Subject: Re: [PATCH] checkpatch: don't match __must_init as an identifier
 prefix
Cc: <apw@canonical.com>, <linux-kernel@vger.kernel.org>,
 <driver-core@lists.linux.dev>
To: "Joe Perches" <joe@perches.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261220180712.1586392-1-dakr@kernel.org>
 <bfc8b912ff213357bb262ec2877a338f71d142cb.camel@perches.com>
In-Reply-To: <bfc8b912ff213357bb262ec2877a338f71d142cb.camel@perches.com>

On Sun Dec 20, 2026 at 10:40 PM CET, Joe Perches wrote:
> Presumably that's true for every $Attribute.
> Perhaps add the \b to the $Attribute definition instead.

Indeed, guess we need to exclude __aligned() and __alloc_size() from the gr=
oup
though, since they don't end in a word character. I'll send a v2.

Thanks,
Danilo
