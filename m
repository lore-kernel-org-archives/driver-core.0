Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453863;
	b=emu0TH3KfZL+9r5oSa81mcgTjzSiA3nOJxYuGadtps/YJHiL6XhD6H4/Da/2WR5XTj3J
	 x+7E7ldrC5WRQnA9iNV5DJyFByAmwvngZGMP0Xml823Xnhg16qcfGKeqtTJjI5ntn6edX
	 6I/vN1NOaoUpFhhBB8br4dN6ynEAac8bolYYyk7hAgcMr0tiF93OSQX85HkbE9bIKCOkn
	 p7+V9Vgh/ZAt+DSFzb/IDo93yHIsshIbCQ+1bPu2OQpRdOeaKUwCnQB0hBms4VrlpZXx/
	 Fs1qjk6RlPSGOtIFygaVbaITdHV4a89TfpO85nr151V+tadOjrpXwD2bdYtBoc5BjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F/pD0LXTR9m92KnUotTlL+SLE1SiE1Vf8KKUzDwrSug=;
	b=hlKi12c3PndqSAZ27FFGtADQGaQVn1LC6xPQOu72kf/bv1GrQ9zlRFYyxMFDdS9O1Dsv
	 +nprJLkNUkxtVIq8xzf4oM115BueYxHkkbGVzpvNLHNYa+fTILEE8QBENqv4RG7naubtu
	 lrMehrMOygne6fQ76Q5bPV8vBcmHFlYYCykWHAd5uteDLfOzgjyLea1/SW++Cp38Vx8/P
	 c44cANcPYBxzY3lOvXFNiqaFqiZDTk16aTGqsv7syg1R64jyQsoJi6un8x09ZPWTfooK3
	 Yo/KiVcBMa3+WWT5mHreefi6SJ8hqMKAiRYfBjM6d2aCnqtwJWgYWcoktrBhFVgZvWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgMqQmCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EFB606A31F;
	Mon, 28 Dec 2026 10:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgMqQmCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE091F000D9;
	Mon, 28 Dec 2026 10:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453863;
	bh=F/pD0LXTR9m92KnUotTlL+SLE1SiE1Vf8KKUzDwrSug=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgMqQmCttgOnBhhYp9KPKVi9ei8F12/07qCOvIYfxYaw9+cZMtGg8pBxD5sio7Us+
	 OtNVAyDSipratSXcJmzQc3sFgJVfvmSAlO1ul6tMBEBQ06wk7qpWUmFTBbDXS34BPp
	 bY4fPfAZzp/7F72MgnO70EQ8cN06UxYwfW5PelX2BTuPmz3xeR8yxAF7BpCttaCS4n
	 ywwTNGgEPsJ/wtKP53wAsaX0+eOzYcg9DgTst6j0NOqnHVcDpEiMijLo8bhLr962ib
	 wNtad9/ZrG9MNYRqze5EstLz4cTIYLU1nWkIvSXviT3Cr9MIPQabwhJMaXeiwh4/ln
	 WUyg7PNwpW9Sg==
Date: Mon, 28 Dec 2026 11:30:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yin Li <yin.li@oss.qualcomm.com>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Ben Horgan <ben.horgan@arm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, 
	Jonathan Cameron <jic23@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>, Johan Hovold <johan@kernel.org>, 
	Conor Dooley <conor@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Drew Fustini <fustini@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
	trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com, ganapatrao.kulkarni@oss.qualcomm.com, 
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>, Huang Yiwei <huang.yiwei@oss.qualcomm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
Message-ID: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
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
In-Reply-To: <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
> Hi Krzysztof, Rob
> 
> The link I provided previously points to an internal archive that is
> not publicly accessible. For reference, here is Rob's earlier comment:
> 
> > You should move the L2 cache node to the top-level, define a specific
> > compatible for it, and keep the MSC under it.
> >
> > The bindings were designed without any actual h/w with MPAM hence why
> > they are not upstream. We can still adjust them as necessary.
> >
> > Rob
> 
> 
> 
> > > 
> > > On Nord, each L2 cache has a single MSC and no separate MMIO window
> > > of its own, so the parent and child reg properties in v6 do describe
> > > the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
> > > the CMN-700 system-level cache is split into slices, one per HN-F, and
> > > each HN-F has its own independently programmed MPAM registers. This
> > > illustrates the value of the parent-child model: when several MSCs
> > > serve one logical cache, each child can describe its own register
> > > window, while the parent identifies the cache they all serve.
> > 
> > But you do not have this case. I do not understand how other device with
> > different hardware and  programming interface is a reason for this binding.
> 
> yes, the CMN-700 example wasn't a good one.
> 
> The cache node has no address space of its own because it is a cache
> topology node, not an MMIO device. It describes the cache hierarchy
> through properties such as cache-level and cache-size, and is referenced
> by CPUs through next-level-cache phandles.
> 
> This node already existed in nord.dtsi before this series, without a
> reg property:
> 
>     l2_0: l2-cache {
>             compatible = "cache";
>             cache-level = <2>;
>             cache-unified;
>     };
> 
> Therefore, the parent-child relationship here represents an association
> between the cache and the MSC controlling it.
> 
> 
> Based on the discussion, I see three possible DT representations:
> 
> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>     node has no reg property and uses ranges for address translation,
>     while the MSC child holds the MMIO reg. However, this introduces
>     a parent node without its own address space, as you pointed out.

Sure, let's go with this one, but I do not understand how "This node
already existed" argument is related. You have no cache@19870000 in
nord.dtsi, have you?

So anyway you will need to change existing DTSI in incompatible way, but
I acccept reasoning that MSC has separate function from cache, thus is
distinctive device.

Best regards,
Krzysztof

