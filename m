Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811675;
	b=w0nHd1oPssZxIi05qfrDn52YpkerqtYgmMFB79XAPzREVZ/246m2jATkV00+4HIQAnks
	 MYPaGJ2sT/9pILTKbutNquI4/LQ+ES1GiKNqOAcy4pm/iw2bqphxUYyfE89MXhfLl8u++
	 lKbZ++AVB1SnOnBjNVqBvQryGMkWp7KDMZszImS3HlYEen7hJ+PukPQf6OF8y53v/B+E8
	 pnW05w+4qz426BJmWQTdFLJbWaPoaUOw9YJQMoi4ohm5CWn/Buurdlr2l9ogdxJbSWzz3
	 aMdXpR7Wr7tpncF3C36dPH8h3WXDlCMdHfKRD55aTIXFq1mEVSKS99Wnoln+Ar8otvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811675;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=ojSzh8gesYmeBrpmAA0GNTk2yqouOq8NMEYxu+NZT+XzHeK9wd+IRzeQ5BNnPEBNDmHK
	 c8lddMjiaO0pqBVKnVWXhvvM6x7klchF7ZNrQBoNkjgwd5CSi7Ez37kHTbkcB8YxmGtEY
	 5g/POXnjfoAQNRMBxYpQSI3BmX4cdYCi+z0677mNBW6Z5Lk/0RLffui24l54MPDf9SO2O
	 WSCjHkT6aycPFIEn2VPWnXaWcTRK3rukRo5TBJmt66pTFtJzt3dJPv/1NMprf9bWYMIUe
	 Q2E/npSg/UzQ0MXvlcacmsDoS0wkA1OlUdaddGBle9s+pHD8g+WqP2fPQD1NS1dLGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DFC606A68F
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 00:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DFC606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-oTnB7nzVPsyADJXoAzxFcA-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: oTnB7nzVPsyADJXoAzxFcA-1
X-Mimecast-MFC-AGG-ID: oTnB7nzVPsyADJXoAzxFcA_1797811670
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso27017935e9.1
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=r485trfuE0pZqTxbaBNU4/7LiSI3KCYFkkbkrnrWr5y8MLqAWJl7cSJzb7kmBplQoh
         dZjXAFtZap4P0zUMehwQ8U1NOil71qWTnr88MvT4X/N4EGMROOl1jGQ5jz/UbjjdhBN8
         NId2wby+vrDiv3foGg7vvLsHbE129IixB0S6Kacm3upQHv7ftFUXxTfL0/T2Yi6fS659
         9rqn48AZJGRchwnIxOuChixjUzJcXaxr5O6HN1NprlgaTa8bENUvYvPk41fw+KHtX6jn
         KFDMeTQll/poJwe8+1w9FYUbcoGIbnfwGLBJtEkdJn5E+9MVhpIoaLg475lmV3+Ka20E
         sLvg==
X-Forwarded-Encrypted: i=1; AL+hErFf+AMsvrJoYHBmXCswlOOxBS+TUmhD//WGggHsBaTiWdhqcabtnakLrEYn4yq/HhAaiGsAwY6L+f7Z3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEK4Q6SFYoIVyKw7DbXKdVfHGTlux7OdzWAT9SWALjsZJIOyFRh
	+gA1Yar3JGdslRLFS0Mc1119M4L3yxhzAxQVJzkzKGtjH+fF1d3nCa9ToxodLFrHO06qpm/g/T+
	aJC7Hk6MLvjMYtGzmgyYGRM22AVMIasNZZVrj56LFFBFR9wBjV+EK2+gnl/wWsozl
X-Gm-Gg: AZFdTZfZ+DltRndDvxMEOkOnjpPKyWcDCKvcgzReqKTHzzGcnM0hzGJvV8OG4WVh6T7
	mJi6Ds6MkdEy9UDuLEhV9+b9ZLN1LJBjz0/oOeSbjrzIGpBg1w3SmtWf9gsQbA7ZjG9nMwejHoZ
	GtFqlOEz2G8s4ORqVXZla+oPh+/fpfYwK2rvM/0N9FocxC9RIt7PJRKH8b4mTvlWd71rvG7RTDe
	vHMcBdSo4563SU6kvpzhIkh4RzKjt36QfEgnJxmdgrSLooPGKQUXlIJsMyvVypBuaGXNWr2tPH3
	VoK1ME0FCJwL73Js6H6L1oZ/TsosHNJW7MQH5jk0CK9AO7I8A+GDBRczWh4z0M+eUV+VOafLsQw
	RC55kwx2WhsRU9vrKzfjKGcTpnBbvLK6nX9gMbpdOfmsTr8sFGJm92g==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662055e9.6.1797811670198;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: roeYEFZ8t6IV4nnKYejr2etOg4osKttNMr7lLTD96xs_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

