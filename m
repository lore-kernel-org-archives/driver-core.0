Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032498;
	b=1rWTqFRzQWjPS3weBjYA3euR3eR2dHy7fV4AURSSaSPO2nA0WjZDK2R6FWsSZe5JAp4D
	 w7/qR2+FOMZV/+jnoPOfojwu0cj3dQe1Ryf4O7bK+y2OA1Jo2Id84jPW3J2F72YbveI9A
	 Ko9vsGsy7XuzK6UY2fLUCByOWuRY6pGKMHthp2FKUtfONRxmRL8JoFFXE+g9VbSXcqxJr
	 waL5SFdfVhuKFugbPaHB4CAQzlJ/JpXMshW39QAyvUCEiFF0cFEv5L17ubE34l474n93l
	 bJEPZyPnZzEAc+8fo5dqXMU+f+GrdDOQ6w4+O2TKaHIIn447j5gMB1lQO9Uw++ACkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
	b=FKYwsZm/V0zT38GQnZ4Y03+gHUY+S9aXkNMKSMxa11ihC8i8DbW0bMeYqAmZh4x/QBfD
	 GucqjuvtFIlYd4AEc6DM4K68U0YIrcogox5p3zhqzYH0RT+Gridm+T2v8FcTnW6dFhFX0
	 UIDHF3NLMCm+cIfwTp4kuy/wPj4Hjgvw4EVMK7uoYn6oehKoGYznPqTzhvOE6OAfujanU
	 etBFaw0PSAHkQiWz+ljsEYQ8aH2p6tmIK1GxI9O2P/YcJ3iEtK+edWYs1FJd/aZmMeH4D
	 zUTCJ1+XxNrW0Cg/xDbH5pQeehWn1RY1JsrZda48q3tm18tfzDc1L4Dw5QDV1OrTSvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElCgDBCu;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2FE606A31F
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 13:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElCgDBCu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so1384644f8f.2
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 05:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032496; x=1798637296; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=ElCgDBCu5hqjvtIDmxUygi3tg4Dq4VveYJih1XC3NhB9mXXgAy2CyX6C3gK+p88rEW
         O9vpRkaBbDMuqt3/Spja/Fb2j/Y1alGYg//lhJY2c8gr+DEGFJ843KxJL/EVuSXeDfPn
         ce/glLLgQuoiKuDg9YvinvuqgNp94kzPUt1CfXfCMzsXCEyKnZxpqSM/la5s/fw5lgAA
         oDGNBRM4HkRiQC1ZruDyCCX4XAe0+c5Dzl02vMTWuK9VUlSq4WPMOI+MLMn+prS4nilJ
         U3TooHCmOh0LKXgCmQ5hRrjklt3WEIOEuZu3FetrsoGTlxxNjbqPDHKedK3X8+XDKgUp
         DtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032496; x=1798637296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=2CjKkZqzY/jtoxkGsU+xjnKlPUwH6dOQtwBYIo5JLNg7tbqHCw1Fa/PLpwnN1IvHjQ
         dMXEX5i1qf0rwgXFLb6eCSgjjrc+sf3moMkqFvjL9Z+V5AH8PZ2qMbddPVXeV8QaA2C1
         qd0gb2tWmE1iZVWrX3HbX7xBmFOpRw8GTnv7xX/oDmKriycnzc0FL7/K7b2LUaM4Y6UD
         D/t0CC3kmaSEEc9Mhvbygca4Ao0HQuPoJW4HGQXFFbrE/pR/lTu3Bu8EMB/AMBbWD9lh
         5bHp1dr5F5zSRbJGrj0CxPoZb4UFeHJlTCjtdmvz2BU9QDQA0xj5vrFzK3+xLAdLl1qX
         ogIg==
X-Forwarded-Encrypted: i=1; AL+hErHcZJKj0tldL0lWgJ/yWTPQQ0XH4qO4AlPOKnjrWeiqv/NIGFIIQ2EPlUtJ3DoBUN1vxi2/QGuGoqO2Kg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEk9SJgXqEwe4ti6kGZ9QIyYu4GCNP9aG8ht0J8bRuB1lZpMAQ4
	rVKTpn7IqiYQmvJ98xheZPKiiFVEdS3m4ee61SK8IhXyOuSzK/Tnq/Pv
X-Gm-Gg: AZFdTZeU3apSZkZmSi4gdkXtLgJBb6/rz5WdMXY1IeXtxWU8ZtIzoG8Dwsr1mWeqWeE
	4HmYI8dxyJvqi0ovmwnhX30zD9oJ42jVRimAe0yrd71XSIc5stNupngMrg9/lG5gJWTOWofLUwx
	sRK7hfdoSpXVHL/dQH6gYyUMA034X+dqT8dBCBPp22VA8DmSEhJWr3jHutnpFLR5G2faUFk/TPR
	hsX2cpEuJl9WDxCOpRlJXX97ea2rkBCrWf84Gb1ELrrNSyV/Uw2YqE1zLGlY6hHewDz9C4dGDRj
	crYQfPJCqBu7gcw6rtPOeJz6/MrfIgRFVi7erQ5DI8L/EUYrc/JVdP8u/ZlNT/Alm6XLyKksULo
	s20X3oMSIaJ72TuHItq26E4mvYgmR6fWrEnUhkAsmlHCXiwKTCv0mdf/JFWAPdVLhL3j+eAiBoE
	VZzSaTHr3Bye/bEn1KRPaw6n+0KTXC2zAGvTC8CjmvGVbmCNW9bU6bEYvY3/7YITdm5WzgreVxT
	oTXQBkemCZ+QzhRu+4cC9L8RWtW0D9bQDmPcPb4Ud2osZOk0GFz+n33l/GjF5CBnIMXHKXz4hXH
	4sD4oYyPpnfcknwICctWpzxvB3PbfkkcrC3EeWSFmGka4NR5uZg6KKjYDo4m9Ju9sU92oxzIYdo
	EergRgiLd0eOZe9tCOCk=
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr99185655e9.18.1798032494726;
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm5012404f8f.22.2026.12.23.05.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Date: Wed, 23 Dec 2026 13:28:12 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Cc: dakr@kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, stable@vger.kernel.org,
	abdiel.janulgue@gmail.com, daniel.almeida@collabora.com,
	robin.murphy@arm.com, a.hindborg@kernel.org, ojeda@kernel.org,
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
	lossin@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
	lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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
In-Reply-To: <20261222160254.2340035-1-georgeandrout13@gmail.com>

On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> DMA_NONE is intended for debugging purposes and is not a valid
> direction for DMA mapping or synchronization operations. Passing it
> to these operations triggers a BUG_ON().
> 
> Remove DataDirection::None to prevent this at compile time. Users
> requiring a placeholder can use Option<DataDirection> instead.
> 
> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> Cc: stable@vger.kernel.org
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
> Changes in v2:
> - Remove DataDirection::None instead of rejecting it at runtime,
>   following feedback from Alexandre Courbot.
> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> ---
>  rust/kernel/dma.rs | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> index 580e1c3427bc..19d05f667758 100644
> --- a/rust/kernel/dma.rs
> +++ b/rust/kernel/dma.rs
> @@ -322,12 +322,6 @@ pub enum DataDirection {
>      /// The device will write data into the buffer for the CPU to read.
>      /// The cache for the corresponding memory region is invalidated before CPU access.
>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> -
> -    /// The DMA mapping is not for data transfer.
> -    ///
> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> -    /// will not perform any cache coherency operations.
> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
>  }

Thoughs on leaving a comment in the file explaining why DMA_NONE is left
out? The enum's doc says it corresponds to the C enum dma_data_direction,
so its not obvious. Maybe something like:

   /// DMA data direction.
   ///
   /// Corresponds to the C [`enum dma_data_direction`].
  +///
  +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
  +/// Rust using Option<DataDirection>
   ///
   /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
