Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769540;
	b=R11FnkhTlGUIDGt0pkLZSbRsEPYwt9vTflhUMkP66I5AFCqxgBM7d0lnqD/TyyAzw/WH
	 PtADko0Ohh1c8XClbtYvOYutiNcYu1OzgnmttrNHLk5ecX12K7QxgDz3BzrcLnOxxUjfy
	 83EdoCHr3D375k6gBJDEB2FhqtP5BwrwAlcPwaeXH6t9bqfyKNOqXfF8AMDwdt6Vc81pB
	 e8jrGiLVQaEz/X/3ACbJQKEIok8SsH7Ydsz1lS1INk4rIP+u2pq1Hy5QF/1s2NaCv3JUT
	 iKltII/uJ2jq1MjhHYaelacJ5xOZXnS5hrJcUxdVw9io/ReN3G9rY+1CKCONy26FAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iH/hCyiRioJDpy7NEm8F4r8WiK/JbGEk3YEZl86uTSc=;
	b=wBtJVNT1Ilq58Ka20jqPWOwvbAACZtdjjofkfXU1VcHIzKfEjD0o0W6+V6YvT+XWjJhY
	 BemYPE3RhIKemzkcwZRSLxHv4z+9r6bqASLy1FFUsOxUDk9WCdKaD+7LQe2pkrPZbWgBT
	 xw2+faJpFU5FeSgQ4V2Fmcr/2edjJGvq7O442Lz45U+LuU59IZXCZwYxIiJGEY4njGyd4
	 CVD0ax/RbdphIJWXOqSmjDRm05gK6NqKxswokkkLBm8qXDphBiy49wX2Nm+xTU9c1OAG9
	 7sm1Z1H54XOktCZykSJBUA9WIncaAxUe/oB9hGd3Mp4mO4LSAqeWG7xlOaCiztqV51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="WFRZ/pwR";
	arc=none smtp.remote-ip=91.218.175.119
Received: from mta0.migadu.com (out-119.mta0.migadu.com [91.218.175.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94781606A330
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94781606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WFRZ/pwR
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=i2dgM220K8kmcFt4BjSbzeP+pyfk+c1Lph1DNKHXS9w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769537; v=1; x=1797374337;
 b=WFRZ/pwResQVpgvm7rqtyY1RBkFKgF6JUTdA/Odf7h9q9mD2m/nIYfhh2F8NMfNkxwLn1HLF
 ORLx+UGxqQKCW7FWCHD6bUxkGBCv2Tp0iA7mdLTQ3MrHgjPYQyg3jJeHfdNCOfGM3VpK0XYTtz/
 7aejxyh1XyiUrD8zHl2jBtkg=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3343c85f780d93e4;
	Tue, 08 Dec 2026 22:38:57 +0000
X-Mizu-Trace-ID: 3343c85f780d93e4
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:38:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 1/3] netfilter: xt_hashlimit: don't fail reads of large
 hash buckets
Message-ID: <axiG4KuBIkm04HCf@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-2-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-2-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:32PM -0800, Usama Arif wrote:
> dl_seq_show() and its v1/v2 variants print one hash bucket per record
> and return -1 once the seq_file buffer is full.  seq_read_iter() treats
> a negative return as an error, not as a request for a bigger buffer, so
> reading /proc/net/ip{,6}t_hashlimit/<name> fails with EPERM as soon as
> one bucket prints more than the first buffer, 4K with 4K pages.  With
> --hashlimit-htable-size 1 and a larger --hashlimit-htable-max, that
> takes about 60 IPv4 entries.
> 
> Return 0 instead.  seq_file then sees the overflow and retries the
> bucket with a larger buffer.
> 
> Fixes: 683a04cebc63 ("netfilter: xt_hashlimit does a wrong SEQ_SKIP")
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
