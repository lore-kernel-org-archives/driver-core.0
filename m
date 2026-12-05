Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491515;
	b=czzuIzJcgppRpuB8KnSi6h0RQZH4wb0c5VLjMsHSWAUJNDKFsm981jY1u6nKzipe+7GV
	 ApF3Kr+ktovYKIy9KDSlG6KKJLVD5KvM3Ur6L85ZnxwyidqkCsCJrns6h1R+pOIc0IYvp
	 Hxk6t/tfPIymGN9CBWjNXEaTSKX/SjCprUoz9Bf/7zlsK9EEEaVnWVkIcrPZek4gmzAew
	 sz4P1hCAdQsSNJjJMpExgxFLXWzTq7PR/V37Lwri/Bz7XhKRNkk3b2ic3AcsDi+LlceS0
	 8Hq/86XnUV1zK/2MztD0KXivFmhbaqd7adb+FTjeSn4S9l8yFYvl/ZITwLiG+Lxq7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
	b=n2+7sL8bniKsqVie0LtrJQgZCJDtHmk3oAbJmbFJlUP4YWZfdzmD9xNqcNZEdrYWVDVI
	 LGWdmynLWlK5Xj7xzgcIxvyNfJSxEDAuQGBNfUmfz4Vd/7G+aNK6pWFkcdGALdmfGO7Ud
	 zFX9BczYgXhyc2rSfA5M31UNAx1YnX5zni2rbOU9JKIZaPnhaRZgKotNhUP8XOc3WS7FK
	 b5R8sn7HXFL5JzHmr8EOlSnNxayxq1rMle64bMpY8STeQETF4MtBb5watrzK90Y5Kmc3R
	 LXzBIOGyDvXpXE3z73jUe1SYXKuK/QrsoGktLVojEJ7/0pAeeFyBelWSWoGPdCSCUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F06E9606A330
	for <driver-core@lists.linux.dev>; Sat,  5 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06E9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491511; v=1; x=1797096311;
 b=w6hjFoP7ucyukwRP0Qmgx3KwSj56u3pO4/4EMMjT5/XGeZ1Ea4ZkSbFRu9es4yGBXkLrTxkJ
 zwy01kH/44bf2qmBZjZa24RXYgVZ4FxZbQZGnpAQd3+PvEPOv9PSLGc//5ocTLX9LBA8FKRPP96
 4cloEMCDkXz6zQfaNM0rTLG8=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3a745f4f3c09128e;
	Sat, 05 Dec 2026 17:25:08 +0000
X-Mizu-Trace-ID: 3a745f4f3c09128e
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sá <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
 Joshua Crofts <crofts@kernel.org>, Markus Probst <markus.probst@posteo.de>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
Message-ID: <1796491506619.881647aa7cfb4cd9911375a2c6afa7c4@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:08 +0000

Reviewed-by: Igor Korotin <igor.korotin@linux.dev>

Igor
