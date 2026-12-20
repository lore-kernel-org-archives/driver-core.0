Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=VD8/i7tCvd3+vWFFiwk1UONwS/t1Nm10rFbcKGha/FQj6wuOO+dBhb+gKL1pmTp7iWZ+
	 LxDRgednyx/ExkgBJQustIb1dVobwJeCPu6uMTUQyrPJ/wA+A+EbAJHzFaB7dFr30BTPF
	 f1OWKziRSBvPgsU0ruhKhW8o6gfk+PcfXOQ0WG+SP8uzzh9dQx/A0yHTyGTVb4FCnpRG8
	 jw3Ir0LlPu6Ce4jFsmpgC7hd08lPhuBnuH2dslYXV6BMDHPSuL/Co0B910aXUUcuOdWBy
	 DW4cZQburGOSBmpnPEtym2xSoIl0JQOv59gwOn/sSP1kCdhXZDK9t3cErxsMzq83k2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=2k9ILTyFHjtezXBkV+YxhJxzWguud3AmLFcB8xF7YfzXznVJFrGYW/0dfQBZuLYt9q+S
	 iqUHUqU1L6DciaDfV6H6/a5UXVzDYW/Y5OYDPBaQH6eAhURuhFT0aW71J5VBj4XAPAguH
	 R58Wfs2hOGFc7qYOA0DKRLwv2fkoitysGP/IVoowjhjL0W/KS+s8LQogrOXXFxti8r3eT
	 SXxFDT+x1qHXS4p33yz+JoiRrjzOYBQ/8RVQ6p3VWbyx/2BLaqfJW1HXbof5pBiBe6qjt
	 9fJdXelbDBQ5S1Mermbzzda4rAko8ze8nd9jgI5utRNBgILcK5epBoxSbkZw3vE8WAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E776A606A334
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E776A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Okbg6FGt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809428;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=Okbg6FGtMm9RR81MjxarWRXdQgl73tBKX3ZuuFsGAOM/tlOjmlyBrKt8AhjTOAzQ6d6Kfq
	EssQIARnr/uT20z8LPXvo9iy9vaNiXVt1eEj4ZwtvD8Nu1Z7H0XgaJjhj3Lk7ChoFfwiO7
	3jpC7JZcQTMo32XjMVCbp+puLGDYym0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-F21tl83jNi6HSR5bkbYiLw-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: F21tl83jNi6HSR5bkbYiLw-1
X-Mimecast-MFC-AGG-ID: F21tl83jNi6HSR5bkbYiLw_1797809425
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so28775525e9.2
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=xAzTa4VrHfM6DpC8Xd0SVQeljuNb8avz24w/8cuTkqfR33LskA6prreSUmoNQZGRmy
         MreCeloU/EY0CVyeCLv+qFrmu0YiXXjFUE757t8o5s7Anumj2kdd2eo5pVTG3afG5LrB
         pG4cm+erMm2QZhXKk+tk8LZrNhtlx4SwySL6F5IP4QV397gq15/IZJd/fYoJHHwEXa+5
         Jw+OqcFb1/H7IDykzrtFAPXimmGZZFvJufwEMLzQWYxMlaq+lpkiTq44RPpHK6vmM90V
         t8iYV+VW7vp+NljdgfH3tZK+lO9tmzMRE4lvF9PONkVck+zlTrOF6dfWFgZWsX3QGN49
         Hong==
X-Forwarded-Encrypted: i=1; AL+hErGlvZwfzXuc6Uz1I2RlbzxVRb5nAdnnvvIGci/neJ/NlbHAOKcDUOunWe4V5bmdaV7qoDIrtwvpJq/XAg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkM1ZHheeI9eiFW1F5J0AqHS9FOWk0pXRu0eZQdQjP9m94BfqE
	cB7SJDhRQAd7D/ozkrvS4rqf+vWbHqVCqIQwxvfEWLvygTyffz6fah99j6e3CW8v5lMtReVP/Ji
	8W5pXC9KejeU6b1z7EP8jDM4pnnIlq66vwbX79IpeRj6M8IzU6gx9VfLMzz5j3Q6s
X-Gm-Gg: AZFdTZcDcc+FxsBGZMFGTEzJx6s/SjAPZS25h+b9YTLtoz4Nbsv2z98FDsOo5JLBH7Q
	QtnY9ckWBkicuFbyG44N/JybMEF9+l/NaAHPoJ4ztTuXBtLL1jxKZ4zkfRfMcjyWm1XhOyd0Ej6
	yZsTDWKDcNIEPa+dHa6bCvDxj7i45cni5IhIfJ5QREBSm9XKwIb1+zo6+sZl9lNb/9BpCkiEaYa
	TlhaMe9v1B5jHEF6/9I+sUSj4CTuQ1M54tcII0DoR7kKtdwe76RWdvmDDOpilJFXQOTLSvus/Gs
	t8QQrL+iNQayLUoyes+DEvPGPj8D2p12DCLM68Ngs7/q792nlSrbI81E39EF0sx7nNttXWJuri+
	uXmZj51bjCmK5uMY9er5F2oEd1/o4Z1Bai2/NtGijiJX18oxejs/mgA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281845e9.10.1797809424808;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: WGROhgj5_h2SO-eRZnTUQMnq_Eb4yPYA2VwVEY4OjdE_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
