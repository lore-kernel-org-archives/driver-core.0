Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052500;
	b=FTdcDWRSuhMQZaAR1SNAYMPIkXAVTUnaf4NSMhIz0cqVHwYGGUWfAIHtN3+ycozj2Vnf
	 ujOkGAvaFaibljUHvg41KYs52f9qQdOnXFIMsrO+BZCgcm0tj05B0Szk1JmrXf7TlxWqV
	 SZeYojTwx8MngwL9u/VbIFefDhb5wiEWLsYr+pIkUkXPNxs6k7nuZQoNdLHOHST0Z6MXD
	 mPe7OckP+kNttxf2SgmeughcrgyO07WZPhhlQpABGBjIKBIWWCBImK21y1ZdTfKcBIQHx
	 f2pCHqQ924h/tEWu66dB0vkkaPP12dswnTfbEwLdwfgAE7VIbQVTNVe7r3hORPRhemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052500;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1P5AfRjxkVvK9HtSfwCEvxIhIcIXnEKUHzWFr3SULvQ=;
	b=S6OmpmvGjw4g5/hS6H7/7/wcQ2bdYbiwTmTaZQcJ4W+Exbwu1OqTIRtoMaVOydkVEERI
	 DEbHInIThnkrpvlqTWACroHyfKBzPc7LLoMAUp66+tOaDRera81M3u4Afr1eJW5aZ3JQt
	 lb4drOrK9vu08vh8kIQNYfYMaNknBeI/tJVK93SdMWQLqM9PnCxtZgM4374aA0BhSCQa5
	 e77PbQMOoifl7ic7KHdlaCv6Ys5QwXXeyGH4vxzhJvK56fkxMOg6WTS29w5hxPGrzd3/z
	 xS/38VMvx9GveyDOBWKw/KiqWvNwBh1IcZ99O5gcqGBRugDXO74LlYylgEbFG3rs9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWAUj138;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EE0606A31A;
	Wed, 23 Dec 2026 19:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWAUj138
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6942F1F000DA;
	Wed, 23 Dec 2026 19:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798052499;
	bh=1P5AfRjxkVvK9HtSfwCEvxIhIcIXnEKUHzWFr3SULvQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HWAUj138yLyRvGoXP6T/IOyK8KkbfqyVacAbEr0IFruSusOAhtcqCEcLgFCjyJTXQ
	 Eg9ECwkqQcIeR6jyvZ/6so5SKIYV3vrXYBYnx/dBCQGgX69/mucTdAof7XTdGZbi0V
	 dAORme6hmcoxU/nsDBIDOjJ84HVfjx89CqJpgFSg72OGBZBGzAuxnsLxYpfVcDz/eB
	 qoxR1n3dIb3ROko2bVnNwynvdsIjMuny0zYya9flXqYe5wQAiNlLybEIF020lH1TK7
	 v0crri0PzeIu2OUsfLcfX34j8Hb6Rpu4pUfKY3QfHxBlNy7Q22/lAnT1VSbBOjdPW4
	 jp5QCGp/JXMzg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 33B2B3B4D335;
	Wed, 23 Dec 2026 19:01:37 +0000 (GMT)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] regmap: kunit: Test the cache after failed raw
 writes
From: Mark Brown <broonie@kernel.org>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261222-regmap-drop-failed-write-v1-3-7a0782c6d469@ahmedabdelfattah.dev>
References: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
 <20261222-regmap-drop-failed-write-v1-3-7a0782c6d469@ahmedabdelfattah.dev>
Date: Wed, 23 Dec 2026 19:01:31 +0000
Message-Id: <179805249126.962067.5968236841819619832.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1096; i=broonie@kernel.org;
 h=from:subject:message-id; bh=AOhhIjiUUjFiyD0HkxLzcroxPnCRlRLmIJTe4bS8ItY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1pHoEK/5m7F0g/1TgbGaT9l9vfiG1nE9nbuh2TV1tv
 7W0W3ZBRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZy6AQjQ8fyV3tSru69+Jtp
 zps9vw/lxK979IFTa2KnRKLtn48buO0Z/vsuq3aYcMf36O9ia6sOjzWK/IHKZ/UDgw1KQ0pklTe
 mMwAA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Teach the raw RAM regmap to fail writes to a given register and to refuse
> gather writes, like most I2C adapters do. Use this to check that a failed
> raw write drops exactly the registers that did not reach the device:

> +static const struct regmap_test_param raw_sparse_cache_types_list[] = {
> +	{ .cache = REGCACHE_FLAT_S, .val_endian = REGMAP_ENDIAN_LITTLE },
> +	{ .cache = REGCACHE_FLAT_S, .val_endian = REGMAP_ENDIAN_BIG },

> +	/* Go through single and block writes, with and without gather */
> +	for (count = 1; count <= ARRAY_SIZE(val); count++) {
> +		for (i = 0; i < 2; i++) {
> +			int reg;
> +
> +			data->no_gather = i;
> +			get_changed_bytes(&hw_buf[2], val, count * sizeof(u16));
> +
> +			data->write_err = -EIO;
> +			KUNIT_EXPECT_EQ(test, -EIO,
> +					regmap_raw_write(map, 2, val,
> +							 count * sizeof(u16)));

The sashiko complaint about allocating under spinlock with no_gather is
valid:

   https://sashiko.dev/#/message/20261222-regmap-drop-failed-write-v1-3-7a0782c6d469@ahmedabdelfattah.dev

-- 
Mark Brown <broonie@kernel.org>
