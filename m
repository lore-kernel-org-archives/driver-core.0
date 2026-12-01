Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132057;
	b=2SvVwqsXl5Pe5bkpu04wz+nLK+aHYlZWxhIRWkgyNPoELdKO8SamQiRAeosPbgXcjRY5
	 5MHpmD5EP3lUGOl3o5ApyUfAUmIvEvS0E06ZUrLyLAcD5brsXvqVC9tFEib5m00Qw8/AA
	 DNoNy/YctCRnVCi8sTY7HQi1O6my2kIUm4+Vl7VAz4IcPB4vPRZfHVfOvkQqnZthiQdwp
	 wkdlUb/Wlhoniv4iAUGcUpq33GBh6IySIjX0YS17CbAzgWG000/ZN4u1cRvl9IQCufuDc
	 +rlT+58fPqdZx5+q6f9eMprpy24enHQcE91lyyiGsiniQ5YYcrCH0oB423Uhi7Edsvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
	b=21/zxlXntnCyfByrotlX2TPncjaRAL+Yf9kvQ9bGSWUnoBqzN030zeYoj9xYdUda3mE3
	 gsaODa8+63/cOWiw7ER5icpLeQJs/qmRj5PZWoX4PnEOfzN4GIcJQWG67xHkkl0xxxsws
	 KjsT5xG7oVAKDFBvwG4x5LaSMlaRX1iZbh/hped/D5U7VGmgLEA36vVpbyj59ui1KFPOA
	 h3DC+txmPlQRgXpW20NlIZBk0hfLxOZCpB9VIW0/6sY53WygJr2Nv8Dp6DXMcX0yMSx2k
	 mqUUvbp8HBatMH8IITDmdccVAiLIy/CE+xNg0HaKnvtxzIJLkoBSdQ50IzdjC0glOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99DD606A689
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99DD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92107df3f13so111037406d6.3
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796132054; x=1796736854; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=HbqPmFBzua10vvgQ0lmiq/A8Pz7sNsVh4FnxZfChLMJUCuPtdNwlAXn4JtdXhVqETx
         5WV+kfbLfkXvkYfkO4zg91AT3LfIatqnN1o0gx7IqfuGth4PorW5IdegWMUAqRzxAW42
         0BO0WI0QZ0zXoB8dlfHjK0LrJUPeKEp1fpvzUMMcS0r/DW9OJMK01ws0/boFoCzLjZcX
         2Z3KJKtzhV+yI01KUUZR0ldGsYH6oPhwANRPdnOIubc0fi8D+8mi4rNwllHRDKvELqX7
         O+W0y0K7/aUXASHuc2XpoLhwkAQJNuA0pH82hfAmG67scKFruaBPrHQsQ+kcJzqmuZi8
         wGiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132054; x=1796736854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=BP07eX6zSi3QCDyj3w6S2EqZt7f6bvh9je7yLb7LDhCnh519pW8knBzKdwutD9ZxbX
         fAlnoExUPZD2pHTBbTmxJL7SejxiUbCAPhCUkD7Dca4XzFc08TZZ14NvNW0InO2eGLtu
         /uyIG/3pLlCvrJaRcC5TxSyZmOl52ghQEvlFzJNWMNNX/HAcVX18nLXj7fXoEeaHnRvI
         88OjeNAdYwOIfFhud+G0M9KMCYoM1f8IM3wF+9eKyCLPeZ+zOSX/FXWQWJQutM9zrfSM
         bwdVG8kj2HXNSxBWPrj7VgNgKWc++gL01csl7h8x9QB3PqBHJfijomu9XWIb60jwziKj
         PU3A==
X-Forwarded-Encrypted: i=1; AL+hErH6vEFVWT/81E4gGbgmTo9e354g7+MA78igKUKIAPJ0o8Ntka0+JQNULcyGvVQ+Vhcv+WFPGvtj8H4SGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8wFVof+90rMq2R8o8GtlOVU6H6VBVHfGQaUzYEu/pOgHIccikR
	kMQ7cPBYnS9w7MuFFW8c0dkQFPmTj3pzV1ORSSyy+MXRRKfM1k/urstqxWG338h1exU=
X-Gm-Gg: AZFdTZc0gZKejaGAaVn/ZWgEovdytehIcPoEo6kMrKeVERRk722RDb+jQzIOKE0S+06
	Rd4u7d+CpFPVZq1XkgJCOe6658hmx8qOY0e1DxXlW+pA0T86x/Cy6Ft+RWknOPnNmlPh/tdfkFw
	KmLfFyV4lyBp63MQ+sFRXESuDjZVTY0TIX+wCz1pAxLf3TO8LVa+5DRmQxLUCiqQlioDtc0bo/B
	n7EYxr3nb3XLw3+9cOXNlBEAQCs49VFIM423GytmQir0KG8vrw1K2DYYD1JAnj0CCCE+YN5kSmX
	jyFllfx4RCI6aw86yjwWGINGFOgW4cqnr6q0MkQWBoBflRua14p9XJvUi5VJmGMHCBB4adYZ/Th
	1mLrfW84S/V+NIqv+BZPSY7s+ckmfqlwWGW7wraOS2v1uL2ZqGy/+kFSNijbg7wg5oDxSuzMduu
	kirTIzYyEkqfoYkUxaAjy+N7vfFc5RZ+hc7JlzfSYAIz/WH07H8pZ4a25fv9hNidIbzN6WddYY1
	KH8uggowhrJYhYuHHPtlwDAm3jGGbZ6/KY169RX80rFGbYv7BI40L+TWl8T6C2AwlHUkJBGgOij
	dF2VtA==
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr694628096d6.27.1796132053820;
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm325769616d6.32.2026.12.01.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNzo-00000000ogh-3PxO;
	Tue, 01 Dec 2026 09:34:12 -0400
Date: Tue, 1 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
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
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
Message-ID: <20261201133412.GF1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
 <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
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
In-Reply-To: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>

On Tue, Dec 01, 2026 at 12:45:37PM +1100, Alexey Kardashevskiy wrote:

> PCI_TSM is built in (drivers/pci/tsm.c) and is using the
> drivers/virt/coco/tsm-core.c's exports (in C terms, these are not
> even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.

Yuk. I think this will need a look too :(

Jason
