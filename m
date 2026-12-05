Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796497591;
	b=vJ2XVMqaEJVCKF1CuMVPTatrLcE0bgUXac5iDBx9gmsZYAG6Fgfd/utSpYICSWiw9ULd
	 0PpmBuMcguIdED5JBJVsCNMjWzvt9eTM/4GxqiMVhY0SdjvXZGJtF0ybTNIdMRdGkhIHu
	 ZauHEBJflXaF8mjbDg/OEavDTvT+ovh5swmv8f94g4TYVImu6KVw2dPyTlspAVjn6/bgu
	 Duora24+PAJsRcjaFSvx+Twr7TLB8SQAgPwUePfYsAaPn9EjB46prLxASZ/b5mK72FD86
	 Ki+c62Ed6Xl/Yno3framCxQxuQO3c/RkRmpi6R06Jkq3gkQ23FtIbhPKekhg/6OUGoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497591;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=;
	b=EJExe6HNyA6a/hzIOYI2WzR7OHAnochWn+MyF4rdvpAOp4WdMbmDU1il57xq4HLmYCt1
	 eKopclktqhz6KH6nbcukTrsKj2a7xixNgAXH6ynNkfiTWSafZXSjlpccEGMTrK+xkyzYS
	 nlh9d0Q3YbboGERlWtlfDKbXcDDR7j4b1pcetoVUz6YCGSDdR1KVemcADlKh/LBI3u9mq
	 ySk5VlzgnvbuzubOBpEAwW0dQdQiaUUBZZKV0n+qS1scCVtEBooG880m8+vW68WNEJ1wD
	 Ec0/7VCQjwZ/WR+APUIJd7XQem6dVwefXB5/6UR8DnVwp1VCk4R5ouz/SG1pQpXWtLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BT8Uznzf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21071606A31F
	for <driver-core@lists.linux.dev>; Sat,  5 Dec 2026 19:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21071606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BT8Uznzf
ARC-Seal: i=1; a=rsa-sha256; t=1796497578; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IXKUgD7von0SGm7Uf5ytrgJxOT/kmVIWjTZ+4n2YcuiqQzHp8ZZemP7x6yHqKQraHMW8DsHo7QcqTXiwD0ODpONX0q69NHD7H57FMDb4sJ0Q/UvXvNikGRaTVFqJ7ihY5YCjnQaUJVzs1W7px3PiVAp95lPlRQdKZnhRKLdS42A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796497578; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=; 
	b=PpipvutRaKaIy1vF26YZx9iFTTAF5+eSTMJesovzFhSBdmllUS9wB6LjAHL8Du/9oS7WZVGc+aDWJ+lxV0qe6jYLR7M97UbBCnrLTuxsKaj0iQsIXAQGOkl8hc8xZaiF8MSOzO8iwePKJWwK/77xD7nPEeOQgpJxx5QVFwJpBVc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=BT8Uznzf7uM/nUso5A1zWak4F0p/fNQVkv2q7yZydbmkluw8v5uBZcWOgkT2aoe3cX1Cp4WT0uxohFbnM/cf2lMAbxw3MpQAXDyvAyuO/9nHbCffRt4XjDHfII9+zXqJcTOHrwk6CirxB4uoau1mzNpVn9+63Vz55PPqw9jLtew=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=+8hxKWfjrhCH2lOGX3R93gBjZ/3azXcdFhBDfO1CpTQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796497576501736.2092759093401;
	Sat, 5 Dec 2026 11:06:16 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 6/7] rust: usb: remove the disconnect() callback
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261112005455.1224352-7-dakr@kernel.org>
Date: Sat, 5 Dec 2026 16:05:57 -0300
Cc: gregkh@linuxfoundation.org,
 rafael@kernel.org,
 johan@kernel.org,
 david.m.ertman@intel.com,
 iweiny@kernel.org,
 leon@kernel.org,
 ojeda@kernel.org,
 boqun@kernel.org,
 gary@garyguo.net,
 bjorn3_gh@protonmail.com,
 lossin@kernel.org,
 a.hindborg@kernel.org,
 aliceryhl@google.com,
 tmgross@umich.edu,
 tamird@kernel.org,
 acourbot@nvidia.com,
 work@onurozkan.dev,
 igor.korotin@linux.dev,
 bhelgaas@google.com,
 kwilczynski@kernel.org,
 markus.probst@posteo.de,
 driver-core@lists.linux.dev,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-pci@vger.kernel.org,
 linux-serial@vger.kernel.org,
 linux-usb@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <E9FD32AB-0B63-4EFB-9441-1A2CF84C0E0B@collabora.com>
References: <20261112005455.1224352-1-dakr@kernel.org>
 <20261112005455.1224352-7-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Acked-by: Daniel Almeida <daniel.almeida@collabora.com>
