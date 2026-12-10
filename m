Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908872;
	b=JxKw743Ey9R9gVL7aLwHXf78eHk/8vDzbij9i3NPMX+7VpoStyojlNu+jnb8LPusRUb3
	 6wFFJs0vZLICYW16KXM8CGVzmtkbEk+BE3EGZV3lwP4WZz9HJYIsUc/asL+LnikeEGfAp
	 9i2c4KrbkNoiPvQQjsRGQtRGk/IIMG2TakRnkmCG0NssDWp5DcK4PdRAj+j7IQYdMr7Z4
	 ntlALqEVT+/Kjg7rmYbNPbOE3AIkmAVPy8puUGjdx/Mj4P3EFlmgE9YqWdMAim1MqGHdG
	 jwJtifPGKStG2XUBr0wydJglrGPF+Y2afgWB1694in4ReTvDSEMr+6h4YDuwKg93eYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
	b=HCe6ZU5IIx1xYyICisQlb6XyLJTHiTRGe8TdIAI8hz+Oke7DwLWR/PCsaycbMYWCLv28
	 FVDg8VKwB8gIq4P3bq+cSWB4SaHQOX+KZnKqCU5ujuN7G4dZ2pc/4E6Aq+TNPrv3riFk8
	 Jq9ImnjR91auSZEcPdpDCaXdF8Ewa+gO8GEOPrWj1AG32CrP3XrzaSAQ7AUzIplRlD5j1
	 TTIf4gZZ2OUwlsolR0Ax0OnEfu0KHEL1wWZNM6uO9Y5891A0GN9KLGuBH1jEjA1ZLQRAU
	 hmL0E+ILNd/s5f9Xq/pIoTw8gzceLVJOiMQeY2QAKqiK6QlzhxWuAFLYRgLi3npVHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="LdMVXr/F";
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DAC606A329
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 13:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DAC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=LdMVXr/F
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so247825585a.1
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 05:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796908870; x=1797513670; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=LdMVXr/FECMt6YpGc6WilD68sQoP4sY0z5IVakZ/952OM9QVJ32+jda46s5l13J1rf
         ei+ZdGXObaz/CFXLyWt7iANCCdXC4tcKh08QAwwNts42J8XE660MVQ6/7b1SoQyOKRX6
         ABRaRW5vryMtV+c0t/wDmIFDKQ10BTQwZp/wmmHQZLvt7QQr60qY88afshvQutkoGg0T
         xH+qVMYvUHbuJqS5oVh5mASro2VZBXLLr3/isBurU0ZM0mB+VjURFD25fxzAzWAGaVqE
         nDVKP5qQKmz/Qpd7ZWwOVUAPqm7uKYUvokbfVCb5WYwF4ea3X3U4E1ulR3P2VvAwKSaY
         /tSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908870; x=1797513670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=YOeWv9Hn4NmSZ4atT6+4rXf4e0pAxJxRK/iHRj9fT+U0Lq4RoahZTiMtpbvB56Rybn
         ynxIk3LPKdrY1MZHPy/iy3dD0yR/58FvZcOpzSd9Ql23LPk5KWEepXFVKShiBEVO7Cru
         xFFpvl4sfP9UKFs6urdwAKUDJSjsgiHONQk06mGrmzFLhkx8Qxihc3tP+4haXpbeImt+
         gBj3Bvca8onD0k4bPcq0C9yNmLFUCcag5DZOtui3Ul2Jsn4AOmgh09ofc/X66+kvPR2i
         dBoWVmd4hzO+dUtg4nCgKZ/4bnXwaFRy0HZadfOOoO5efXnQlnl1Gj9+R7zXIyAJq0XR
         kaUA==
X-Forwarded-Encrypted: i=1; AL+hErETl0Wwc55sUzPS1BgphnnmITTOsoNmTDwSaPoV/crCThI6zmlNU6J4Fz4wDeAFIjDr4Z0cYWacLBNUxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOlf/zoqfcMwrca5Xr8DxjAEwY7H+38P2J5MnHqQhh4613Ol5G
	L/53eullmJK1zTVsolg9aSFiiUib09ZPk0RNBnU1jD8CCIGWvVOkM14ay04mrjjcS9I=
X-Gm-Gg: AZFdTZdXYdpMxVOCGqOZ4pYPfJJKl/mBkBUaZd6zR0gZrKhD2YzIknE4StRGDpWrNgy
	ETjkmvoqUDE4pmDr6PFvdDNRFK1N4tcN73I09dEUBB4Z79qgmrkphzzmDYunWYqx1Y1e5xFu8JF
	poGXr8z/JPLO9yWMCmwP1XRa6FaYugzl4O5xclqZQNfq3827a9v+jfLu7LVC9lOy893o4r8Expm
	Izl0qE0IKgW2nWkuNR7Y13VhP9zFl7my4PrnYHAxfZW465X7hESyd0Cfmg/FY+WnHN40fD3U4FA
	yxP3AOEcaholUK6sg+3AU027ck+zmTKCOV3nU3pEozqPnR5Lh3IKXt6pX+tTwlONHQBvhBj+jKm
	b6uSEYNNZ/+Gt3VMUFueXP30H9hdWfAjNIwYfZpXEucJh1PoplGxxQ1/HSXbAzK3m1oOv3hgtkf
	9z8VDez2cCRCTVRtQx34mHNDG0dEjyz8vt2Uq7Tu7waxPN4l9j39OWfjWWmOiaeZT+UbAtnHnNo
	h15zj6XkJayI2dMMI+1SF4Sv9AlZSw0/h4QazRXsFuTOafl7HO5vHA/U5qvRSWQ5OlXBGvgEjko
	l9PA6tqrzJc+UI8vlJlkJzkaTjQXSHuImvOKufT8UdU4nRaZWsna6qTTPgL/Cq2pGeVrrPqIRRU
	OyAtLXo3org==
X-Received: by 2002:a05:6214:29ee:b0:921:5fda:931c with SMTP id 6a1803df08f44-923c36f6be2mr93987966d6.33.1796908870308;
        Thu, 10 Dec 2026 05:21:10 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d295sm41805466d6.28.2026.12.10.05.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:21:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbe57-00000009xii-01y7;
	Thu, 10 Dec 2026 09:21:09 -0400
Date: Thu, 10 Dec 2026 09:21:08 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261210132108.GB1855835@ziepe.ca>
References: <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>

On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> Next, when host invokes TDX module to do measurement fetch
> on behalf of guest (and passes the guest nonce also), TDX Module
> based on earlier recorded information can determine who asked
> for this measurement request (given that nonce should be random
> and bit enough collisions are improbable) and would know that
> this this guest above and update digest respectively 
> once it gets measurements.  Having host indicating his own measurement
> with some input bit helps here also just to save time for TDX
> module search, but it is no longer required. 

Please don't rely on comparing nonces, nothing should rely on matching
random numbers when we have definitive knowledge available. Just use a
bit.

I still don't think there is value in this complexity. The hypervisor
can still trigger async collections since it sees the plaintext nonce
and that is the main issue..

> Yes, digest storage per function is what I meant when saying we need
> to store digest per TDI. Our minimal unit of the control is TDI
> in FW, so this will have its TDSIP report digest and its measurement digest. 
> The fact that all measurement requests are handled in practice
> by device PF is separate, but guest requests measurements in the
> context of a TDI, not PF/physical device (which it doesn’t even see). 

It is normal to assign a PF to a guest. Make sure you support it :)

> > It is OK, but again see above about "tsm provided nonce". If you
> > expect a collection to happen before the vdevice is created then you
> > can't store it on the vdevice.
> 
> Yes, but this collection will be done only by the host right, not guest? 
> For host collections we will store it on our analogy of the pdevice. 

With TSM provided nonce, I think the idea is the host triggers a
collection, the TSM stores the digests, a vdevice is created, VM
started, guest observes the digests from the original host collection.

IDK for sure.

Jason
