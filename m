Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737240;
	b=bk0IGASszjIalZCPrE5wMLVKSXjICDX3T6qF6t185Y0IgEnQowBkL6P5pip1NVMgzdoo
	 1CghKxP/acKldWdJDg40C+s7TS6Yo00QZ4rcW12xU+mARjGPEbN5slwRXsv0TtMuL6eUR
	 clVMEiGz+BDlrziid9XQKYkFfxma3gfN7y/qXZg+5AqWPkNBxfvCYgeuP+5VvZ963AEQv
	 2sfy0FH5WRlr6KuqGlZnf7gf1I8ekYEmsre5X0/KJf6xJukVpJcN+o8E5RzLxW1mNnntB
	 dQNT+2fAv8vTntJDe0jU2shgO2XbVYb/wPcsTkAXK6ySUD9o0KpaPZ+oyELDJxoQuPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
	b=PM303ek2M/S1I30svqgsDtYz+FFaWyihUjqg4hp3boh95Hn9lvKAsCiutdvxzXCQ4BW9
	 02MagFDbGBKdMuQKDeKRiBSftL+xMUJHIUfxygjsnNnMy97NT2Nyars+wTVfoHAgzb22n
	 CyJko1/Igh976BtVTNI8yyXTRSOhiVjO46nTWbw14dFVyWRMmmsCt0Hpbx1tWsWLBWbfd
	 3R1oN3pscM3LCPqQrl7X9KXjcYWsqz6LgT8Zc3c25iXXrE0tmDY01UmpgoCXHZPQqkc5o
	 kcZezv48d0h2MgJnaLV2r817Vdi2SUqzS5mzwUauNTl/VoTw4srv6jgYFBnCKAfIDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dfBIEDBV;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED34606A31D
	for <driver-core@lists.linux.dev>; Tue,  8 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dfBIEDBV
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921ddd1c983so50147106d6.2
        for <driver-core@lists.linux.dev>; Tue, 08 Dec 2026 05:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796737239; x=1797342039; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=dfBIEDBVvHVSDd8NPylPiUhOWJgWkFS5wT/vh1qiZiUFHYn3i+0Umf6ilJ37ZwVl0G
         Xgtr9rqv9KepqkyaCgy09t8IJ6OQwFjOHA+YUzxXuDHxixBdqXRPMsosbrvlnaVKPzol
         YB5eRAggyfaD0OMBIYJwG+aB6dW31FQj69+bfypdrbUz0lO2rRjtck8527iQ5OSsGhmI
         JQ37Yinm41yTVx+njA7QjHnsGeS+onGmXFXg1jPw2fNmWBB5rOKORJ5kmSgGPHHvcDVK
         tKN10WAXKyNSpu8Zd1lcX1jhLpyrIPAxae2hxfRTLlRzn88/x7qcaxirUtOqM5jpfJxT
         NX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737239; x=1797342039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04o1BS6bQqjxS20b4X4zGNeRUmOrU+CUWvNdra8aNPI=;
        b=lNzKl2w1JCg+Z6r0XbLCWqwVq9HdtNrYL073NY2geM9VQSyMPj4IZXt7W6hGrNBhYY
         +16x5RAV0ZPhmeURDYYWNBBUhBXomDoLHmP04jPzGy6yT9v3PwG7ltHuMfO1IYxAJ5wH
         7mGEFwsyswOtU4jPBB7qFcO4Iw+8wEcAuPMuPLtQMPsDFU9cR9qtZcW1dudJQf9GNKQQ
         M+a+RJFs7MQy7xSrDd5Z0khm/SwEuzXrf9OkpVreRgiq7KkaCSR3ZnfjMkHgK0Ha2IIh
         UdIbqkdoLJ4phYrlvvp4Ynfi9Q8RnNJ9zanCauYBCJ5rFiLQQQ3otQmJuImyyKGYaylz
         7QyQ==
X-Forwarded-Encrypted: i=1; AL+hErETa7YyNMnER9S3C+NC8cPSWkOWWNTVvx8e09PTZFhAskrBtq67Zw7+SIdSZIENR1JlWiWDEMEN1lJYSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHwIVFKKBXD3ZiecNOZGRbD5Pba+cCo/9Xh96h8fxdjmoMY7CS
	1ezAoVKBRMLyyfXZx/677J7RpLcol2pxDgLQHTAgn64SlrL2aOlkUDmyVG0p0mQQMYs=
X-Gm-Gg: AZFdTZfLRir2EIA+e6CxitHWx+x2DMyR/BOG4uhI5gMGc6YTp9+Icmz5/ZImyL3tRkZ
	BXP2vFgjqlldDJTckHLPPmRF6VadHad5KkWRHpmHwS091wCKObE/6LYQHI1EUWaiCt43soHfL7G
	ZOIOHrjyyaM2FqyRilG9RytPvpBKh4ebCbCAajuv93pT5omNZiVoRJUSRL5ylaR6A9B5RO2GIn5
	nikgWmyzAozh7QV2j+SJ8uS+ymwgqXetbF8jmdiv1+EHQoWT3EBAnCOcnSKwBxAdTp6qIX/p+PU
	Fdmz2Gbnn7tqw14rOqBtyx+/W4VGlL7rt5MmlBIZz7vdLOwg3i+4rbfvTA6XBhFMfo8qhI3tg9I
	Actm4Kl+VJAaq1dDE6fTdv3dUw4T31GMuyHtsGls+yZEzxxumvz3ptrTx/hBAep6o4n28fzdYo5
	OW/ZOJj8n0FjBZMzOHAOhFxGmkGjcpK2tf1SseksHCLtA7M0Nl5EkZCoLlI1b1DtbW8tG3c7i0l
	Og7BBTIUM66Ah88CJJpHBWCzncPy0UP0YbFkh9cqEwgzZb7vdSsnlFAMeUmbG1dxI1jw0xxpN+j
	QHE3R2ZfPZDXMISaVA99YVtbqOGLkO49+evTmx88BmYzFU/xWRAfP9P5ddVrh2NTKtEP6n1zYcD
	NBm0QFieR
X-Received: by 2002:a05:6214:d02:b0:920:fd27:87df with SMTP id 6a1803df08f44-921e2686807mr209555076d6.48.1796737238742;
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113630056d6.1.2026.12.08.05.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:40:38 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavQr-00000003QYU-1xqe;
	Tue, 08 Dec 2026 09:40:37 -0400
Date: Tue, 8 Dec 2026 09:40:37 -0400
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
Message-ID: <20261208134037.GW1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>

On Tue, Dec 08, 2026 at 12:26:35PM +0000, Reshetova, Elena wrote:
> > The FW fix is trivial, just provide a bit to not update the digests
> > that the host can use.
> 
> I am looking at this now for TDX, but while such change is indeed trivial
> to add, I am wondering what value it provides.

It is to allow the hypervisor to audit the device state

> It certainly does not help against misbehaving VMM.

Right, it isn't the point.

> For well-behaving VMM, we can just implement simple policy that
> any measurement retrieval prior to the first locked TDI is never
> reflected in guest measurements digests. 

It really has nothing to do with the VMM.

Linux will offer two interfaces on the hypervisor:
  /dev/attestationX (for host)
  /dev/iommufd -> TSM -> attestation FD (for VMM)

The first one must NEVER change a running VM state. Ever. It is not
used by the VMM, it is not linked to a vdevice.

The second one is not allowed to change the host state, it is only for
the VMM to use to relay GET_MEASUREMENTS and INTERFACE_REPORT to the
guest.

The attestation driver has to implement these two restricted
behaviors.

> Or do you have a usecase when host/VMM (not guest) needs to collect
> fresh measurements after host accept? Before host accept the use
> case is clear to me, host wants to see device measurement before
> accepting it to the host TCB.  But once this is done, rest is
> governed by TDSIP and device interaction, no?

I don't have a concrete one, but I've heard enough people talking that
they want to continuously audit the system state I would not be
surprised that someone wishes to poll on /dev/attestationX from time
to time just to audit things.

But, the main issue is the above API split. Either you make
/dev/attestationX properly independent from the VM, or you disable its
functions when a VM starts to prevent corruption. You have to pick one
or the other.

Given the triviality, I think everyone should do the first option so
we have nice sensible APIs.

Jason
