Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870956;
	b=LKe4JERevz/qNd0td9GtWTWiJvFjzywOklWXVfFQTpCQ7z/RS8/YigOjgjCcgDrF1sZI
	 nO4/l8KIYHOOC0LbDPQ1G1J0469HRUOEzHVg5g93jJ5b3xxi2Wt6mslzt70T7T3xt+9vb
	 fQI/mwZtuw32nAcVaSHgxR58gVOwshFwLteIECxdzGTx89JfjZ9/fDWkt9U4LIhmeH/xA
	 G2h7UsgUiRyT0uqlzMD70BVyOJMfctiwnDFPXc+VmEvImyEFn39PS+nls4146R41hlkhj
	 JS3Ab7az5vrgsS9fxb/oh3xrgI9otNS9d/auU/vq6FE6acdICVkaRzEnPdrwkSs0u3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870956;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type;
	bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
	b=LZfpg40WHPW1MPNV891XCFh9KZuOp3UsW1ig6ViH3U+7Cf+k6eeBlTpJhJ8mFhEFL4aM
	 FcqkSy5lUw5BUUqAMXXKrS/UmnZZ+3vUi1aZy3JidjOSWdX+G5g/9JX7A2cA8ZCtEYT6p
	 Cpl0lulb0smfwQBPMnsmUHljqBFJin5EIxQb3ScU0UT/5G7D0Eiq5zNSeAe5YEh1FE3He
	 Xvb1sDttpt0EqzoCUmMpKcpNiX8TybkvjcgiThIfjSpWJV/0DrG1JPsF4N1joRMv+o+wp
	 bKthdqJzBxL0zuaR+Gzvz8Q0/JxaGCPivldliyYPzZ+p7j5KEtfnV+syTyt11G9yfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ih6Ioi76;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61700606A33A
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 16:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61700606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ih6Ioi76
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797870955;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
	b=ih6Ioi76EKoubzUFR8KNiuuh6fnaJqw5BlwSLrF41mb/WOlLBqI2IumZttcYNbtx0CUyzE
	PPvi8FBw1Xm8WsQA/UPFc6tc64B4XzdsqAJ1qg/D1s2UIFxvxo5G4dyR0KDgVrk9eLYUE8
	1hUR1CrhOKGUhoq8l7iPffPdE5jQoc0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-2-XIM3Q9d8M_SC2ByHaZrUEg-1; Mon, 21 Dec 2026 16:35:52 +0000
X-MC-Unique: XIM3Q9d8M_SC2ByHaZrUEg-1
X-Mimecast-MFC-AGG-ID: XIM3Q9d8M_SC2ByHaZrUEg_1797870951
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eb608d72e0so2789165f8f.2
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 08:35:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870951; x=1798475751;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgUWcIbaiEkjC16CZPLO2TaFolejm3Gswu8zmADdl8U=;
        b=VOjPaPKVrj1ZGqOjxNDtuZYgrffZtq/vbg0vtvBFTi9/gya7LF89XwDzI1Ml2tq0aW
         5/B3vqS/Rcz5nwmgpY1rfIg34oAA6sNR4LnavAqUX0ormKGGulUOtI3n8Gvt7MQCtbTH
         9QLSeuwL03Kcrz3MsxHuZtTasm1fC7Ads+RKogFfC7a2sZkqkHBrUJD5ACJMvYse0p/6
         PA3Fh/VV9mW84QIn6fY7derBLZXmydqnqdHISJ29yva+zpv1tScmo2/053+LTPLckiMj
         vUdteVLtbfIAFUQKqw8ymgTAc3ydWnrbzxdZp1ym529EngTnUXq8w5oiWH1S9l5O4A48
         jdeg==
X-Forwarded-Encrypted: i=1; AL+hErEt+3VDpnLCITtFdAyXx2Yz9biXTgIojuxTP1dfn1krif9KVOLF73nsmHWPGJVjhcL5TzPezyVh2If8cg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJa2wOsFkKLo2u7XeqI/qfubpXBNNGXmJzSPNFLS6y0LAk8O3B
	OdpgKtviDO76WvyTclpbKh0ZVFleDacRPOPBkNPOIr1HRbJzvvJNSEyRfE0J3MHw87XVxU+AjYk
	DDhUeDv7MGDAZb/nfn1IIbsuIKeE6mcZN/3tx0g8A4/nlen77A6iNkIe4saKD9XK/
X-Gm-Gg: AZFdTZf6ocIFXRyaCsom12sU8IEEarOeAb3PWDbOeS7Je7rst+ppNXvbyPKZAHn03FB
	qtCf3IFHMgW1Fa6iHTFMuPJT3S3g/FFUfO7fZnbOSKmm98lPTFPjWNKixDfZ3+C9R0V0r0FLa24
	gJxrHA0LQwMWyqiRbyZQHz8hnd1le3Yabsy1KXkh2cgSB8IVTT+lGxBDw5KvmsJ6Vvhxhlap0fn
	rBTY0bBgR8SNdTFXWkbpewG58WfaiC9k3wAIKkTUIvkC9cGpI/4ET5jBbvIn/qBHRU1bMZKDkIr
	on/nDtAKJ0zESGE9dphNRwsGW+gQwXnaxuD21hwwHExLXMyRBcvHFiZioS0YxP1YDi14YE13Gsd
	R3qfg82HDtNA6QCSqcilgov0znjJqtXwb/hQ5FiuX1qq0D8/bylTt88FgdXcfHneoy/tG9zJcTc
	4R4N64XfOJ4GXBoKijdLNsT7TkHDwgel25GLMfvbc9wWOcByuN6w==
X-Received: by 2002:a05:600c:4747:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdc2a87b17mr60368805e9.21.1797870950609;
        Mon, 21 Dec 2026 08:35:50 -0800 (PST)
X-Received: by 2002:a05:600c:4747:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdc2a87b17mr60368175e9.21.1797870949966;
        Mon, 21 Dec 2026 08:35:49 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm234378135e9.0.2026.12.21.08.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:49 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, Dave
 Airlie <airlied@redhat.com>, Peter Robinson <pbrobinson@gmail.com>, Hans
 de Goede <johannes.goede@oss.qualcomm.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Luis Chamberlain <mcgrof@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Russ Weight
 <russ.weight@linux.dev>, driver-core@lists.linux.dev, clabbe@baylibre.com
Subject: Re: [PATCH] firmware_loader: Expose requested firmware names as
 sysfs entries
In-Reply-To: <xlv1fqxjfplu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
References: <20261017142826.2668881-1-javierm@redhat.com>
 <DMK7KD9A3LR1.25UWRP5SLKQDD@kernel.org>
 <xlv1fqxjfplu.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Date: Mon, 21 Dec 2026 17:35:48 +0100
Message-ID: <xlv15wwmoal7.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Yi9UVlWB-XlGgaapMS_na9br53w4WiezDJAVSoO7rBI_1797870951
X-Mimecast-Originator: redhat.com
Content-Type: text/plain

Javier Martinez Canillas <javierm@redhat.com> writes:

Hello Danilo,

> "Danilo Krummrich" <dakr@kernel.org> writes:
>

[...]

>
>> However, I can see how having a queryable history could simplify automated
>
> Yeah, there is clearly a gap or otherwise we wouldn't need for example the
> 70devicetree-firmware [0] dracut's module to query "firmware-name" properties
> from the Device Tree that was added by Hans, Dave's proposal to add FW group
> MODULE_FIRMWARE_GROUP*() metadata to the Linux kernel modules' modinfo [1] or
> the Fedora [2] effort to split the linux-firmware package in several RPMs.
>
>> tooling like dracut. Has this been discussed with the dracut maintainers, and is
>> there a concrete plan to use this interface?
>>
>
> I haven't discussed with the dracut developers yet. I thought it was too early,
> given that I didn't know wether this approach would be acceptable or not. I do
> have a dracut branch [3] though that I've used for testing purposes:
>
>   $ lsinitrd /tmp/initramfs-hostonly.img | grep firmware | wc -l
>   11
>
>   $ lsinitrd /tmp/initramfs-nohostonly.img | grep firmware | wc -l
>   61
>

I propose a dracut PR [0] a few weeks ago and the consensus between
the developers seems to be that would be a useful thing to have.

One of the maintainers even approved the current iteration of the PR
but they likely won't merge until the kernel bits land. Do you agree
that this is something that will be useful for Linux to expose ?

[0]: https://github.com/dracut-ng/dracut/pull/2833

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
