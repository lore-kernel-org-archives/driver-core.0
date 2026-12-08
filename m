Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744413;
	b=2rvPO02YxVski1oR8NWVjNPvzQ0PE5mNydoReJEOLvNnrl1qCMZx8/76HAFDLHpkO3Nx
	 tv4XYa3oN0YZvFFTZXKOtqUH8Euplnjd0705ymcx8S1E8CMvUTGFqpzSgq4tpdMjONnFM
	 SaLm6DuEsqIYdmtRd8d8Ex+gY77OUnqfxGeMd4qQsPbry7bUI+FjXShMg2muMVc4gdAhl
	 3FWj1kSBMaXJr0+JtdpNJm4XNdFW8fK2gVMwTeKxRf8eX/zuDnDd1JH5noQ6DWClA7lHC
	 DOlp2phbZE0PFjy+cc+geVNNL/OsprZo2uIETcnY58cUlT0rrhEwdCaSEYcWOsj8XHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
	b=gEDMMqkCbmv3KkXa1qCxlSJzFXpzaIjaWdJqSLQjWiqr1Uv8KpUKgYIUFM/diMiTf++w
	 nqoNzBQ4pXvL+Dj5kfRblIOgEbetbXiVWV0+ap2Z1INATwonMHiOb+BX2gaQJ7HLDGHjg
	 Bt3Nu5ah7lGg/Dwh2zsUoedJnS/yXM1b1/UBnOkZjLv5v9heNbFMkBpCXjdjSQ+QCrhUB
	 titnK4hWoLt8IzC3Pzq2oF79R6tmbp8ZONVPvalzPclSSb8J9TD0uPQIp0wuqjVMCoocf
	 a0adJ5ObdjHh4sipD5tTjWsyZWWrQbSlXG7dXkPmW1NZ5Nn7FefP+EMMyYH4KK/U+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43437606A32F
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43437606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CqkiWjto
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55ade1de0b4so48477371cf.3
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796744412; x=1797349212; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=CqkiWjtorH2T7LKGcgoG5c+LKmNS0hjRTZtmJFXMoRvBlBCAVZ/Y3g/X9vaMZ4Dy9S
         YYx+UUrNKrTTRt9mreiweGW0fN3ldoIvJfTJWk0gDBXVwZkh2fYHSY110tSa6Sadpy+/
         3TPTy7qWpYDCfBh6xyaXDdQMaVzyQ56xIHdtwBFwq3BipkEDvj+wBfTJVBMA/CYGP1cC
         9UXeO4bxP6OplQg3CUMZZYUNh+4e1wmgmO9qIc2zm0HtkQIpOpYnnNDQlA2v10NJdauS
         tmUoyja5PFt2Gz7Ei7sNwNQuQsW4rPTbYlp4ZpDc0TpOwkb6hsRTMBNvqpXT/jGvXktM
         ZP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744412; x=1797349212;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ar2hAYt+foQdNqwQpQhmnB1N6uAN+3ykRnRI0qLoDk=;
        b=FmMSN2gOz5E8KC6R2BBiqSd+aJ9H6PdQwVYOI1CRf8Sa7OAG/EjDqdue1kjF4/mZUc
         Ijedr3IffCGWK4MSQmnXhTFAdk0LGlybEM1gnWg0xvPXsE+nlZrUrubznuGHktK+iXC2
         YW5nQmVc8/Gs2xHwbnlKYgN8Qe3I+/x5BqeiMyMC9moYZzhNbgu1IxfptlWcFSTu8yF+
         zuIES2w1j1nV78A1HO2CKaJFqV1SK/P4SUjcid9v7KI8rjF6uJQKCz0KKwuZyIfKbjgQ
         N653iIVP1j7k+tD2z9B3w5YmpzaKn8aggFSaFx/pHRu4aVyFMoPd/NNi4Ga1CQymQtBH
         7AUQ==
X-Forwarded-Encrypted: i=1; AL+hErFLv7fz9GCaeHsja44UrSYIIx6lpmSOZrxj89xjErUWaJFdnt14nj2dvZ/P2ysuHMZW3KpOp+I0Ug29hQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/94MRYu9qRy0A8HNlbvK5dHGy7C8uzreXsz6Apk6fwuEXiA5JS
	oDQp+abc3AGQvl2tvYZ1UhFdt6Vzv6n1wkC4cW2hVabfhz4jdyLu/X9QPJaYuPbZJPk=
X-Gm-Gg: AZFdTZcFh8nzk/qLc++4/W8I7OqSXHidNlHneNJD4NZFU5qaMBsrvMp3TlqJ2VQvf5d
	75SjWd3zxb2YEDbv0Z2Q3My6GL/2/X6g6Vp4iUxISRDXbuMJgkEOfvKMc27XWDv2Ylt0gLxq+s0
	1nupmcMOahnA/IdimiqcmWq9qNgLBT3rcqy9WNLxGz/YLRAJ8EvP3BBmrTyqe9YjxEFCsxdvFKw
	1+6sol7N/ELGmpnK2epQKXrJnqIwiReYz9rE8AoSGl7cVrpFCZE1170RlSOYOSWzRfsa6gmipP6
	Qkz+91HiPMrrLrY261N9Eythea80mo+ulxbtsHGK+WDlQqNqpkdGXRXLVR/JR9sQfrytqKoMfR9
	be59wMTBZ1fov99mBwyVBiHULmEA7yZGgd0EkKbOQCYXRQ93ECbZOwY3O/jLjGO30nPEQZ5RtnQ
	LCPhRX/IHCLOiLzPf7LMUW7xRI3qIUBJLeQLJBAHzXudEcKb4LQMreQh+V+9QoTk/h2+sYTrrje
	R0mysa4FwRXLLmYs+vo/ClIprXCvsXVYMlq9vYHmAF28DxLBPZgDAAPAGUBROVbGlfWqReufmjf
	diNyhgKPZTePOwVMLw4TdqjY5cOIZKiigcCIE54vqoq5gEbfBLveGFJV02rkKlSttUawjrVbXq2
	HzXWu0dgm
X-Received: by 2002:a05:622a:2506:b0:536:65fb:fff5 with SMTP id d75a77b69052e-55e38da0144mr191589291cf.60.1796744412284;
        Tue, 08 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm117285241cf.14.2026.12.08.07.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:40:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaxIY-00000003wrN-2PzF;
	Tue, 08 Dec 2026 11:40:10 -0400
Date: Tue, 8 Dec 2026 11:40:10 -0400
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
Message-ID: <20261208154010.GY1074888@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:

> Guest can indicate to TSM directly when it requests a measurement
> collection, i.e. for example by inputting a nonce per TDI, aka
> TDG.TDI.WR.
> 
> Again, I think we are in agreement on what should happen and what
> properties it should have. I just dont want to rely on host/KVM to
> orchestrate this and complicate that part of code.

I'm not really understanding this flow.

At the end of the day the host needs *two* different ways to trigger
collection.

The nonce isn't really the important part, the nonce is fine to flow
through the host.

Jason
