Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643572;
	b=md/+ytl2DADxvMqGjbLaMrRZsUA59SRuzse6EogKmsKDKjwIU9DX7cRIsix9vCelcsTY
	 TjbMP+0af2dSQRjmgwsa9n6cj47Y6bf9Z7PZ92l9kMUs1ZsiR/PFyXy//072MugKY7xHx
	 tSVI0qs80IzamTiXPATXHHY9HFMZD/PC8ONrEhaunmQuk2MS9egglX236xXy8jPnEOmkV
	 RIA6ktlymqW5RaggV3nGgznEwcyi3ouIaZJneV+DwXPLDB5pzO04rNBFBRffS3V57hOI2
	 uXJgabmXqAPVOVEymMSULEG0oX5cuNfgyF2mMfbTEwQU4cVeXQvDs1hUFNKJ9Iw6z0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eMg2XzW29LuyQmn+ahkA1hBkv+dCxdKrX2PnZtxJx0g=;
	b=BC1ARa/K+SwfFotl0Q/qdnNe8LlhxJr5RLikXvCfFl7Sn6ZXca3bbV4YPyH0q2NTiGZN
	 3XcB0GARQbT4IbusdDqOLq/kUfUab9Km84f2kM44vVkQrl/QL/417HI92Ed5o2Lj6OFby
	 l84QKayyLmLVEKOX5FL98y/A3ZLk+zkzp5jjEtUg7qY2PqZGFCDdZkIh5LCnB4grcWDdt
	 WCRWRV4yweWlRGiEoT0yhWmkOld5f8l+neTZSx0r4vFldqvPPriiWlE+LuX3fJPYSUCQ6
	 oRHwNYz4QqSay3wkirbHRt377OzqwyNpcoXoJGAr9qB9+HwpvEJPoCZ4RKhEbo0XFFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwexnOzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B640606A31F;
	Wed, 30 Dec 2026 15:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pwexnOzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394B11F000D9;
	Wed, 30 Dec 2026 15:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798643571;
	bh=eMg2XzW29LuyQmn+ahkA1hBkv+dCxdKrX2PnZtxJx0g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=pwexnOzPbghmgBiCq4axjsF6ZQWlWOVKnOu4sXtgA1oY2dCW6Z/jrGrFI4qMqo60e
	 ZE4zy2l6uzrv2Ttfv4NjZ2Sc1EbLryg0Fq3om6x6OOmzc0ANcQIWH6kGrzmd28MTkr
	 pyn962k961+e4VtaHJSckDbm7uf+Cg5vaqt1u5KQ=
Date: Wed, 30 Dec 2026 16:13:24 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rahul Priolkar <rahul.priolkar@asu.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Subject: Re: [BUG] kobject: uevent helper can execute with a mixed pathname
Message-ID: <2026123000-celtic-abrasion-6e54@gregkh>
References: <6b351aaf.c1436019.35ea36.0e9e@mx.google.com>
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
In-Reply-To: <6b351aaf.c1436019.35ea36.0e9e@mx.google.com>

On Wed, Dec 30, 2026 at 06:52:31AM -0800, Rahul Priolkar wrote:
> Could you please confirm this finding in the uevent helper?

Why not write up a patch to fix it if you have a reproducer?

thanks,

greg k-h
