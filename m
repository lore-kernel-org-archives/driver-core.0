Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491523;
	b=xk1gK/s+YwGnnt3yiNXaKteAlLuFI3pzAsuYgZpKsuZHAcBDTpY4tphdUGekvBN4KQxZ
	 OFPnPgrJN9AnAgnTvUHrh8YCQ4BVZomoF7A/Aa2sAWswe77IwElUE8DiccJKKYiX23556
	 aVYHlTFJEomjFhEgHx/q6yOLC0x46gk59aURcQUJ4/W7hRI5iH31z6u/m10/wSw2Mt8Zv
	 d0SHFi3ONlhu2Xm8a64e/8ldRSTxg8ux4g6xlCl5dY76Y/tj0mvXBx4A7Abd4J2gGhPcG
	 HqLDIEYk7EMbRgBxFrtbc0nDhPHDJTDP+Ml6Lte2FocTwwt7vR4BcMlBft0Zs5Wdq7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
	b=1CNmFs89K0yDFjG7ArbKyDkh0PdJWdL+MATWrb0FVFbxEawE1/TPI1+62wd17vv0aiQj
	 3GOGKGpFMphNfoNUANAb6XEdeoWxbQBA14mc6jutv740hPNMURDD99qJbCHXUAseY7M8W
	 c5p9QWpUf1XzgIEYr6BCu1k8ZSqrFwXYOcDvoTMfS/UsBGe7ml9coAKQGAFCR9Rs5auP+
	 jFc9kd60MVjZMLk1r7SRBTVOVYgXpDx31eXLq0JLeFgvI3sC42ja5IvLZzMq8Uug+LvrU
	 LlKZMnqv0RTsFY0JOopfqwK9kTXa2Q3YFkymPDVPvIq5T9Y9jFOjiQ4FS7VYSnHZSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7003C606A680
	for <driver-core@lists.linux.dev>; Sat,  5 Dec 2026 17:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7003C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I+f8xPMs
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FJK95/tFyoizyMlVJyWVF1j0A9S+F8peAvfqNf6jMBc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491520; v=1; x=1797096320;
 b=I+f8xPMslJhDd7hVaLQt4avpSTopt/zczfFRRcQofPNsBCin9KNrfLW/cX1c7CXkAtYj3cjI
 FHV5gzU2MguhXJU2gE/N8An8gNKueO+GvNGTAcXencmHmn/cbRDOL+5YbREoitKuoy8zyMjyhRy
 BmEE/saliVIGal81739t5Sco=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 831316b2336dfab0;
	Sat, 05 Dec 2026 17:25:16 +0000
X-Mizu-Trace-ID: 831316b2336dfab0
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, david.m.ertman@intel.com, iweiny@kernel.org,
 leon@kernel.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 bhelgaas@google.com, kwilczynski@kernel.org, markus.probst@posteo.de
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5/7] rust: i2c: remove the unbind() callback
In-Reply-To: <20261112005455.1224352-6-dakr@kernel.org>
References: <20261112005455.1224352-6-dakr@kernel.org>
Message-ID: <1796491510449.3251c715df864fa786afb370f6daac9a@linux.dev>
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
Date: Sat, 05 Dec 2026 17:25:16 +0000

Acked-by: Igor Korotin <igor.korotin@linux.dev>

Igor
