Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650646;
	b=RCfpLfVIBrV1cmZUJ+oNHyxKv2gGx/rsmfWFFUIDn0oH5/JCZNXV+rCKteazQO+WfE4v
	 wbtg2OGvfYKSnfbm0WXMj7BdCONFQwxhXk3qIwmmJM1Q1yOiNaYV59hHCdr4ZzZoWMgjS
	 9yBLGEhxLC41aJfBZLO3m7xX2cZsmoUiDQogpVgC7cQyRIe8z2m2fnpyVdUPwwiOpeNj/
	 PmEwq7vckA73gZd7nzoga/MxOQYj7WQ0BLp82rdyMR/KksXhMykZsRgXo/AssGj+RaRbg
	 KZIyKH0cx3xC8f4Y+l3wGeautPdecMvECATbMvI3ANaVKrJDgiVD9DlQ26xyB5zXKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
	b=fI8gp2Nuf9dI0ExsF8bjUrJJvIBWrEsrnSpAZDXZI/RiCoATABDtukwcoFBP9ojqcrhp
	 agOA7iMX/d1KCwjBRxG4+YMVo4+wvzMHKenQrAYs45+zKEm+zzFg+09iuXlZ+G3eShcaZ
	 okB10+yI8HSpUfFrY0oLqi5X7XnuPKuxVokDfsSV7VH1A+YI31UpBh9xyZ8CNGgAIvYid
	 7uAt/wSBzwCLOMW9MQygJx8bhktfwAFDqCY1A1AhgpC/pg7IRIyitrLbpmU7A0olTmZ0B
	 TH8aJ6qag/In/gPSJk22kV5ZxAWuN8oy++WjHL30oTTZWLrydXgOF0SBlqDifNj+PJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=USub02OG;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D07C606A322
	for <driver-core@lists.linux.dev>; Mon,  7 Dec 2026 13:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D07C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=USub02OG
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921365696d9so24287846d6.1
        for <driver-core@lists.linux.dev>; Mon, 07 Dec 2026 05:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650645; x=1797255445; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=USub02OGE71LYsZb7Lq+p1voFytEdyG28+U0JtflhQI8F8UCu3WO8rPwoMybkvUAs9
         zNtc8PCQZemx3JcwX4gDPBP4UADLnlW9/CX2+0/yXQJ18SnFq5c9Cgy8jmzE6L+6uRep
         ia7lOLi2YmSkOyUchugY3PluG5b/vVouxxxpqFf/0GIuAkEBwzBkfiKJ/T42AEAbnq21
         AcGCSsrC8gMugDctenRE76IctDin1LtEYUKOvMZDWD2bk/Y06OetUohIQr000+Md+4FV
         8tsxt8PHNh400Y9+2i5brA3G34B1q5FV9U9zAx1leivSpjLdplk7xEb5cgI+who0u71N
         RTQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650645; x=1797255445;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fopdSLjUahFpA9/2RzQXfBMLWAz5Gz7bmrXSp6lvjEk=;
        b=V7OdJEF7PyVuahySN3OhBGXVGyD4fQPbyPmVt/NFCVcUu6UEdEfP/u/SWRR9TM1Yrh
         woD8QV8JU2oswMwh4U8IMNOUMHSEJ77HgxWRdOR9KCVFugWk+8ObrBPFBuJCxjaDaVES
         qZmBf7G83c2CcFiPcdkaBHEWmIneFubW1XEL7rdbDF9pi3CPyWHzI4MKl3GrAehXjMMA
         jdoQbJNbjOttJzgTayzj54m/GfDM+gdQN66XkfGDgneEYuJ4mPqe1WHgm9NYprsirRSx
         Ycs0mvICGAB2zJd9p41YZNd/O38ZnDUasq8Phv9PvQdhuL1D1GN9ql3d0ttTkwa4DiHb
         Xqpg==
X-Forwarded-Encrypted: i=1; AL+hErGb+4pAbodswLus0xlC6O65sRJ6CHHPN1px+ZKJ4Q9O6BwqhvT/ZQQUV7Ap6PjxlKiSlYBDkVXDAJ6xEQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1OtZtJwMZ4N78OwOzWDfeXt1LB2l/ukNvvC3cc6wvuxk1IMKy
	1LKedH0w5CCNkSK+7aISIr2Ry2ZOU9HJYxuaZExwle37sZm0M0F48mKcyRv9mThYYeg=
X-Gm-Gg: AZFdTZds0Z24g7i59vs8jVC0sB7wC2E2P+JheRk+G0kcjP1SYG5RAdNE/IHJcCpdzme
	KazEf7WDytDzjc9sG9r6/cBXqM6c41gl6ElmuhVano9fF004y2Vk6pxtOXeUlEFMN7Mmg6/QimF
	nNj9EdGEcGElwpE95J7Z87e/OtHCDmo45gqoGfjqUnNvThNt4DktNidEdGwYKM6G5J+3Ux771Hp
	7VtBYMWGnbxz5sDyxFnSLLllH82d40my4qnU1HjAMJ4L2LBjSPoo0o1EjZWl2Q/tVTMxuq3K+6k
	nu9IosFrGxz0b+2OKYHileDQwhS9Mi0xIk1rdL03ZLjpTiEoq6/Jub8v7SEzoM3D146hK/YgyTJ
	ctoolwmQiNHv0MTcrKJ8+5ZH19boeFgLLtXfE+LnzW3yg9GdBU70w+wtIHpP5Qwe/Xld+56CLgx
	7k8s57hjkptF6CX9fjnxxOt26A4Qoel1JtPIGhEq0titHysXyCXBuyBUF8XpFv+h5kRh5y7mzdr
	qMbGA6PVVicJU5ymPpD7yAkDaVokA0tqA2k6N0qBSaw+MzoF/F/ARfgH3zfcT81RFm5FF7n4ku4
	PkaibmKeIyVy7k8VsI6d0HHHHOlkg8674QND/POmtFw6abQHUiYgb84CbppTPwIuPvTZZGsPhT5
	3DSeXQeQpwuJPtTwEVW2Soq0sRXHHhFQ=
X-Received: by 2002:a05:6214:dae:b0:91f:3230:2a4 with SMTP id 6a1803df08f44-921e2686ab6mr157828926d6.53.1796650645444;
        Mon, 07 Dec 2026 05:37:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm90464566d6.6.2026.12.07.05.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:37:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYuC-0000000HZtm-0vp5;
	Mon, 07 Dec 2026 09:37:24 -0400
Date: Mon, 7 Dec 2026 09:37:24 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-input@vger.kernel.org, netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/17] driver core: Expose device trust authorization
 through sysfs
Message-ID: <20261207133724.GM1074888@ziepe.ca>
References: <20261105-device-trust-core-v1-0-1e536825b4eb@nvidia.com>
 <20261105-device-trust-core-v1-10-1e536825b4eb@nvidia.com>
 <yq5a33s9pogf.fsf@kernel.org>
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
In-Reply-To: <yq5a33s9pogf.fsf@kernel.org>

On Mon, Dec 07, 2026 at 12:27:52PM +0530, Aneesh Kumar K.V wrote:
> Leon Romanovsky <leon@kernel.org> writes:
> 
> > From: Leon Romanovsky <leonro@nvidia.com>
> 
>  [ ... 249 lines skipped ... ] 
> 
> > +static ssize_t trust_policy_store(struct device *dev,
> > +				  const struct device_attribute *attr,
> > +				  const char *buf, size_t count)
> > +{
> > +	int policy, ret;
> > +
> > +	policy = sysfs_match_string(device_trust_policy_names, buf);
> > +	if (policy < 0)
> > +		return policy;
> > +
> > +	ret = device_trust_set_policy(dev, policy);
> > +
> > +	return ret ? ret : count;
> > +}
> > +static DEVICE_ATTR_RW(trust_policy);
> > +
> 
> Should we have a bus-level callback here? For example, for a PCI device
> in a confidential-computing guest, the callback could reject a
> transition to the fully trusted state unless the device has been
> accepted through TDISP and is in the TDISP_RUN state.

Why?

It is a weird choice, but there is no technical reason to prevent a
user from selecting that configuration.

Realistically there won't often be a difference between adversarial
and full in a CC VM unless there is special driver support. There is
rarely a vIOMMU in a CC VM, and we already have forced swiotlb
protections.

Jason
