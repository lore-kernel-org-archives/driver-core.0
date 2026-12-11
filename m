Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998697;
	b=Y6CPvXDAxXv39O6MzXEiwEItqT6OlkSwZOdNvjRd4o+cqN3EbkXYxllF1fRGIwFWppdz
	 cUSZz5vwFJocqS89ZB1hWuHdmJHzYW1fU+EJI/6yZIsPUQcIaDfuWbAp6cnuaT7TyfN/K
	 9A6qCxrv6kRXCf1u/ogorgK3wg8HVCm7lXOiFl8rfwhprQNWVizsOjZnNgDU3d4/B47Fi
	 yLEriKtjlmn23KxWgSOKRlqDDW26enByl8OIQp8pjel/sdzPvpSkY2PB9i97IrPPiYw+d
	 9q7v9HRZ2lCrs52ZQOallY+lZN+btn6vHVR6x0NxvQANkWQ3MPqltnHRi6hj/oFYxkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
	b=vicwBddLO8Fe/pqMuvB0CwhB1dxo6h+6OmzyiHh6kYnRUoOMV0ooxf4lgo+FvZmPDwDk
	 c4N1MqKwUZewKBJaKP1qE11o6+dkYFow6kTrQINT10dUVNUMXNk1fQf3UttWNq61d+LAt
	 3rcUDziaTIvk7JE9wX0H1UfjLpWP1lhje/gZA6HYE0uXe/IyjHsW9+tq9qmqvWWU8zgD3
	 UPUxFdUtCZ/moLuOKokLjWZVJ9jv/hNDu3izVlXSBLH4qQrBs+NdHvmc3es6y2EbyLNkh
	 +BW+C7YAP4gtegn5FjZaeSyP3hWOci8Q4JF+dnEXnENkDLcnXgf755002Js3+EtCidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4E6606A334
	for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 14:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4E6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f2049ea7aso73189885a.2
        for <driver-core@lists.linux.dev>; Fri, 11 Dec 2026 06:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998696; x=1797603496; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=GnQqMmzE/w3aV/bU8Uk/z0zZWZtlkbNEzd8qvC8Y92jLaTS15kw9e+jWC1s/k/PCkJ
         ClPbzF//eVKywgfICFNNdSNLTXABFahGYK906n34yJNY3dw+rE79B7BKksfIgcXZV2Ve
         1Q39e/v6NWfBhy0LHSva6aeDVjSl2ucGvqQ+LG/aqZUmYRkJhEB0YjlwLoyhl3Olml7p
         a393hXjqZuqdKcdYijZW7bpyHZKRN41DwUYEQljpYhevTUBrtwcEpVgOmSXJQC8u6hJ3
         viIoRmhFLMEEf4EfAbhvkPpI+jNLs8BNsBKaFMUbTrT9/0DWwS/Q5JjnspcIVzuF8h3F
         +iDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998696; x=1797603496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=rygpjsXzd5jv0Ca/Ca2L2Z6uUdqjdonrg34SGfBdHKPiAymnE1wRyJ0XVPomahVdL2
         BFUfrMlglXmiAF03JFHLHB2mx3qtfvGHDmmNVFFLcVNDnGxEK2Fv4gjJ3iFxSSIIB0jJ
         uMJ8YG5ADkTu/mdEHohGpSPo2uuNDXnIOSL6rtcPdo2TSTy53bFV2aZ2VmklBOkh/4nN
         9tHkZxFBnif5k2iNYWu7iF/xRpTk238QGuEzqwzuniDxLR8R+mhfZ+mbeNAb/mJClhX0
         owj9dPMPxWEXPLq8bLlmunh6V0ru8xIYYdc0rlVavkzvTaR8CQgJNy75CPTGdLdhhpaR
         q3kA==
X-Forwarded-Encrypted: i=1; AL+hErG2IM4GbDZbMwCO0bosmBRHWjQ6WPOQWatAj5f9quhlmIjaeXTqXnvhDZkRAHsItdTP6H+7VOC4T0N+hg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8uz5Sv8equoEwvOjkcfvTOukErIrB8b0dTEtxMV2YuQy0eqAzt
	ZvJDa9l4p71b9DzwToQYGeCA6/p25tZOd6Bil0CeQcT0H8d6RSX74ZpAGI/5s8Zbgy0=
X-Gm-Gg: AZFdTZdZsO4jj0bhejiLbs6ETPDz+SnmUQshc0Tq8wvrZLu3gqXz2Km3T+Uq+wdmE3g
	Z/XkquubTfKqAQ4Eoq6jR09SS9NqJeW3OQG/46uPB5mn3JO9GFVZKx05NymHcwqyYUw4IB3cG6R
	bQ0yoBUXcPOFrEZ20ebVY+g057pl2bHTtb1BBeKqgTE+r3Y6LqAKCB9ZvBFbiygLSPJwQyTbTnn
	PMVrW+S2j8tql6nd5Un2RNLnm7ABoDAeuGi3dqyyPh2iRf5HRGLzZXfkwZsY2CwF5MUxBvDLTVv
	WQODHjGtcRWsIH3LrkRhlbeh+35iVEfxmYj9uBT5mkeShnoNyEgux848BQc9vbbNeFVZOymgEF1
	yy7VV499tl/17SeKuAZ2EgYHlRdrpTG8n3an8lJgDlajdLvSrfs6ZZ4oy/TxMwpA1dto4qOxezo
	DkCeZJjcWxCOddOExjMAT+3NJbgDp/Py1ltiIn90qQVpTJXF+xfGpQXrht8+kH7Fk1Fc9DnWkIW
	rUO3gk1V0t6LL4AAZZoVauFJTXZ8zqSVvTrWP6cKqgpr0MVcemc7Ij78p3BtuGd3l5F93delu02
	qtlhPo3Hq814LdA9ONF9KoXT9V5xC9HE5Vq2BWoBvpRuJ/5zhhqgUllO3Kt3pb+inWtUd4beG54
	atRmbXmxd27kmAHxcqzlvQc5jcDG/aKQ=
X-Received: by 2002:a05:620a:29c2:b0:949:8d02:38aa with SMTP id af79cd13be357-94ae6dd86b4mr387265985a.51.1796998695960;
        Fri, 11 Dec 2026 06:18:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm240284685a.8.2026.12.11.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1Rt-0000000CqfH-2t2s;
	Fri, 11 Dec 2026 10:18:13 -0400
Date: Fri, 11 Dec 2026 10:18:13 -0400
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
Message-ID: <20261211141813.GD2497031@ziepe.ca>
References: <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261210132108.GB1855835@ziepe.ca>
 <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 09:08:45AM +0000, Reshetova, Elena wrote:
> > On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> > > Next, when host invokes TDX module to do measurement fetch
> > > on behalf of guest (and passes the guest nonce also), TDX Module
> > > based on earlier recorded information can determine who asked
> > > for this measurement request (given that nonce should be random
> > > and bit enough collisions are improbable) and would know that
> > > this this guest above and update digest respectively
> > > once it gets measurements.  Having host indicating his own measurement
> > > with some input bit helps here also just to save time for TDX
> > > module search, but it is no longer required.
> > 
> > Please don't rely on comparing nonces, nothing should rely on matching
> > random numbers when we have definitive knowledge available. Just use a
> > bit.
> 
> But where is the definite knowledge?

The host knows definitively if it is collecting for itself or for a
specific vdevice. The host can always tell TDX module.

There is no integrity or confidentiality issue here, a hostile host
can only cause DOS by causing guest evidence collection to fail.

> Host bit will only indicate whenever
> this collection is for the host itself or for one of the guests. 
> Or are you saying that *in addition* to this bit, the host request for
> measurement collection should contain TDI identifier?

Yes, that's what ARM is doing. Host knows exactly what it is
collecting for.

> (you dont need the bit in this case actually, you can just provide
> NULL TDI identifier when host collects for itself which is always
> from host pov scoped to device SPDM session).

Yep
 
> I know ARM's RMI host measurement request is VDEV scoped, but

Yep

> for us this request from the host side is scoped to the device spdm
> connection (and since only one SPDM session is done per device,
> this equals to be device scope). 

This is wrong design for all the reasons we have recently discussed..

I'm not sure it can even work for all the SRIOV cases?? You can't have
one digest per PF shared between VF guests. That is completely broken.

> If I understand AMD spec correctly (Alexey please correct me), AMD
> is the same as Intel with regards to the host facing interface,
> i.e. device/connection scoped.

It sounded like it, and has the same problems.

> > With TSM provided nonce, I think the idea is the host triggers a
> > collection, the TSM stores the digests, a vdevice is created, VM
> > started, guest observes the digests from the original host collection.
> 
> Yes, in this case there is an additional requirement for the guest to
> securely access the digests from the host initial collections.

Yes, I think/suspect so.

I think probably end up storing a 'VM current' and 'freshest' digest,
and you need a specific operation to make 'VM current' match
'freshest'.

When the VM requests collection it will trigger the above
operation. This ensures the VM visible digests change in sync with the
VM's expectations and don't just randomly change while it is running.

The host decides when it issues a new physical collection request to
update 'freshest'

'freshest' would be stored on the physical device and 'vm current'
would be stored on the vdevice

> Btw, is this model smth Linux ready to support in foreseeable future?
> i.e. do we want to design the flows now with this usecase in mind in the
> way that even if we dont enable it now, the overall flows/structs/etc
> are ready for plugging it in later?

Everyone seems to be reacting to the one customer that is asking for
this weird flow, so I'd like to have some notion about how it should
work, especially on the guest if running on a hypervisor using it.

And from a guest perspecitve we can't have the digests changing
unpredictably out of sync with the host provided evidence.

Jason
