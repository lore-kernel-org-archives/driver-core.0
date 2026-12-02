Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226941;
	b=y85fCB4FFHEgUZ7sERr020V9E+Quw0J8f9/p3wnSoXJKBeZFjThpHKmUNYBkeZymAc/9
	 yU64NFYvxR2M5cMaDSEcsv+sMfmEn2L5cOXW1lZheOmqQuqW2M4V7lJzXwz0rYVlXyVDv
	 WKTgldzCms/uVC2rCQCXGbgjl+idDBiG4rFh8GMmdkoU1nC0ZbP8vzx4Uy7JgJPIi5CW5
	 POGZ88djM+4xcGcXpsHVVUDkD5tWEmehoTf8tNqapky4su+4klPS7PbVl+mf0yIJekUAK
	 e+3M+lsrS5lzKdqTr8TnnNvohAFgzSo52PWJT/tt+WLQrtLG/fQlU48B+FIlHrjF+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
	b=eWxBSwSwCb6g1YJI6VTkTxpkeen0qv9Wh/UVEZndiwDxLW+rvetT2I4uPGm1+6Z6hIQy
	 t5fGzWKSHFvH5Qy9L30F+bS8rzMvUvrFTSUXTgjUVGQXaoCpDMAJeinxsGbdFWgGlAd+c
	 6fNVdie0Z19aXJhaZXYIJglUteKAkJOMJbZuvkaaAGKK92IQbmyzEbeBvqxq3CMT8bG/F
	 pyfyXOh7DNw0D3cp4+mrLPASm1tAN+iGUgS9QgbhQPHFjCX22dIsd4DX6JYEttu1sUvZh
	 l1YDcmFS8o0pZlD7OSy8cfXOuLbY+ebi5VUyeApAs0cRiwt9kbO+9IvWP6stD25VceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127C5606A323
	for <driver-core@lists.linux.dev>; Wed,  2 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127C5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=IZYZ4jvK
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9212dac247aso129123236d6.1
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796226940; x=1796831740; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=IZYZ4jvKlsnGr3KGwBJzfl/IEv2IA7TxzwC76MOsH/Hwoys7i/pmxC6zkOtIeQuCnA
         NW9x8aOlR0OTqY6sH+s6+z7WjrE2c7QSkOGGobCcloJkhWn9mNdAO3fZSDNXzMRWwPIL
         mT9sPixvrQGa/M4q+Jw8ELjQMgVgUnNPSQSnmsgjjjp9zQmHB9csqk5YauLyCiBK8wBh
         OGHi26DKpl0GBdbdLXKM0u4hTEGdK/1tC6/W2sMNj7E6ClCIxlvJNXLcwp5WOW/U4epi
         7lGnh5BSNHqk9JCpNaDX9Fcn23kpKOo+z0KCC3IRcAhJAb2EaT8hYqI2waWmdLfP1Svr
         DAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226940; x=1796831740;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P60rKwtYTGfrePOpYksp1p+1EDetYzPPs3Dph7JwY8=;
        b=LLavx0G7s0nyGUu+yb1pUj0rEIizkrkZkfMDPu7y+MaRjmRoaM27fbglDm8iAZEUVH
         TDI2PZgNZAHYF5fehoJSo6w/uJNZx5Rz8MePj+aYtH0DVrpeuoA7JH1PN7IjBjkC2ynj
         gnoRmCfue1gaM4vxdsQe+K7rHNqgj1yWCemxp+w7J38ZiG0y6AibLDJuBxV+kIhyXBIo
         OlYcNLDiLUCyo2AJ3xr+mY8NmG+ECFAD0ZYhGs8TJ/e3ZE3WNxj/m/H2LAXGkNYqA3Eg
         ItfmqRIm0LlSlRbtIdJF8cWMVKsfhF13dRSL/HK6nCfBCYle5p/42423vOCkL2GiR7NW
         +m1g==
X-Forwarded-Encrypted: i=1; AL+hErGyTqlHL4t5xkz1EjoOw1JVlOkULGq0QnSu8qQS+bjxzsUw9o+FfFa+i44ovjFIRm9ZUpPMRpylNCiQtw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/L7VBkFf6CTJtBqmXfVVoLcEppMhYGdP/GlluiE6XMDkPQZiru
	Nq72GDXC4sLQjA2uC3vdvYDviKAgWMBmhn0IoBt670hGvfxRYvvzhlONsYcZeLRwA8o=
X-Gm-Gg: AZFdTZddO5CVPH8C2Ab6LWiFs2IMYB2QFimGXjhe/lJU1ESJk64slLgWhhXD/ou8TPs
	JBd8PQl8ORiiv+/A2u4N0kWcwoHoslSE6fKK86ESdZOe+4fFERGMpiQd7kziuqnTMTqpMhOnO6o
	l8kv3QEyllviEmG+4yCQiQA4bVkcM20RJtN0wkg8s4E4vTibHTlET/N6ytktcZPb48FchWgOucR
	L6J4lykvUxon04ZsFTTbaZCBPF8MhP8N8vwMxBK2q6cmrW+mmW8N2HTHk3THtycXi5CwmSQvxt8
	h3P4bB3qZW5QzsMeLXppd5ZvaDFZ13JO/yP3yUt/rdwtBq77ShcTDH1f47CS6GS3KC18q1488uc
	Bq3jf9oVLVw4DocuJaFMwThtY2gT7rYmWJuKU0b4rl5oRPXHTe1uvevcHeg2WB8Ydfg8Bm2btsd
	3LG50CmtnLd78HtxLjSZjBEyHJXZl7VQ8Tdht1KCiiG1Wrg/5vC8UTDXBlkVSggXC1n1cEk42zB
	AmzqiE8C34mtD6RnzFzdbvuaIEIVpJMWSxkl6zUa9YCfn7E3ymglzTMl5SmcFUlKhQwFGy9Pu4K
	w0D0
X-Received: by 2002:a05:6214:3216:b0:921:1042:c47b with SMTP id 6a1803df08f44-9213496c230mr827666736d6.1.1796226939986;
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm358415596d6.13.2026.12.02.07.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYmgE-00000003wPA-4BIW;
	Wed, 02 Dec 2026 11:55:39 -0400
Date: Wed, 2 Dec 2026 11:55:38 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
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
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>
Subject: Re: [PATCH v1 01/10] PCI/TSM: Report active IDE streams per host
 bridge
Message-ID: <20261202155538.GB919023@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-2-aneesh.kumar@kernel.org>
 <f377271d-353f-4c8e-94d5-98159a66ab28@amd.com>
 <20261124024842.GB9566@ziepe.ca>
 <yq5azeux9xxm.fsf@kernel.org>
 <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>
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
In-Reply-To: <1266b093-68e6-4b0f-82c7-0ba624c84189@amd.com>

On Wed, Dec 02, 2026 at 04:39:54PM +1100, Alexey Kardashevskiy wrote:
> should be enough to get the picture of streams. I have a silly script for that:
> 
> https://github.com/AMDESE/linux-kvm/commit/d2f2e4780b427222003c9b6d4ec2772a53bef87e
> 
> So the sysfs is cure but not necessary and I'd think ctlv will
> report some of that at some point later on. Thanks,

Streams are a complicated thing overall, I don't know exactly what we
will do eventually.

A chardev thing to manage them is a possibility I guess, but I don't
have a good idea what it would look like right now.

Lets get through the basic spdm flows before we tackle more :(

Jason
