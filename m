Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658870;
	b=DstzUryP6oh63ZWarp4ejNifqTx2NZ0W0xlGJCqr75DmSeivWw2vpHzEnOt2pdHqJyLi
	 vJqt9MLGiiEfRzfT7I2/thQKVhLcIi/3gxjfJpsLsuK8KsLwnG3ISCy3vWEbEIEmCuoXa
	 exxfOOjrboJ1lNEK3OBDfT93Y3O2bU696/WNFCZBZrkhzteR3+92OOPgI7N9bXQn0L+hp
	 47sEXHxKK/MgNiw1MlQzaj+OjPxD+adoFGn+x9SdLH9ReNgg6pT8Nw/ne9qR/h2+pUtsM
	 ksCaIai59WygmEzvlM1ixYn383fPhCK+T9LFxBwfbP0fdl2Q6DeYnXzKiWfG737PaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SN0DDwA+fPIF7WIp0ktNUkN7FNOyU49ymx64Q8xp0CM=;
	b=aSAl/4dyOqG7TrZZLDYjRdeDPsO1GxJ3NjUWp7ss43KJLjyak70Klz37FrCy1u/I+Qma
	 F4bDtdgU+eqpLbnQMVsxDaA1rPwOKnSmiJI2B4A8AZsTzYjkSFWz9yZ7/wF3MlWhI/xmH
	 wDwr4Mw8wadZcqabH5+dF0JyrhqBQRDM6PiD1c7Pl65SukRphHo8XYcBijLpiAumi28LO
	 n2PVkkCO0N2dDnst2X5HcIVfxXTsTSZvlSaG76soZYeAbNbgqXoCafJB+xKXKjtQoaU0R
	 9qucny8tjBXsb+87tKPasmFPM1KPmRoJ+Tl3HL6pMfdu8HyqhnenKCoddEMaIWduCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1zE5kKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE5E606A31F;
	Wed, 30 Dec 2026 19:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1zE5kKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492001F000DA;
	Wed, 30 Dec 2026 19:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658869;
	bh=SN0DDwA+fPIF7WIp0ktNUkN7FNOyU49ymx64Q8xp0CM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F1zE5kKqHdpw7C0lYc3ekUVsNzsor1sleWCkmovU9twDYSXV9pDfMWkbTyTy+m9Ls
	 AzkDRsp1AoWm4NeSUT+nOkV5nZrmFqq/lbVJdl2auP0hLI1c4kacFLE5eDRf9bakrT
	 BvlWdoBArDEEYwo3U8tJ484ObEN5p2KOrB8e2WF2ThBavnN/vMQ3azEplAe/VbeNF2
	 2L/CbnVWm4C9nJkMOfIa+4OiYjmpbAZYy7MePKKojJCc3h5RvhSXIS/Kjbrv5NHXEz
	 WntdyV/+opipJ+Nihd52KaiaDIUv/TmP+Il0jkYEZPK9Zobdm1Whxey+T0i61Y0Uej
	 IxPPr5fJ9VQgA==
Date: Wed, 30 Dec 2026 13:27:48 -0600
From: Rob Herring <robh@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 2/2] of: Drop the bin_attribute from struct property
Message-ID: <20261230192748.GD249558-robh@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
 <20261227145312.71222-3-zhangfeionline@gmail.com>
 <20261229225313.GA3522784-robh@kernel.org>
 <20261230151201.75107-1-zhangfeionline@gmail.com>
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
In-Reply-To: <20261230151201.75107-1-zhangfeionline@gmail.com>

On Wed, Dec 30, 2026 at 10:12:01AM -0500, Pengfei Zhang wrote:
> Thanks for the review. I am sending a v2 right after this mail.
> 
> On Tue, Dec 29, 2026 at 04:53:13PM -0600, Rob Herring wrote:
> > I'd like to get rid of all users of 'name' and make them store it
> > themselves if they need it [...]
> > We also store 'name' as a property. We could probably just get rid
> > of that
> 
> That would save a good deal more. It touches many users, so I would
> keep it out of this series, but I can look at it afterwards.
> 
> > It has never been clear to me when we would ever need more than one
> > try...
> 
> The loop over the names is gone in v2. I left safe_name() itself as it
> is for the nodes.
> 
> > And we should probably modify the node names rather than modifying
> > property names.
> 
> Agreed. v2 has a new first patch that creates the files with the names
> of the properties, and only nodes are renamed.
> 
> One case is left: a property is added at run time to a node that
> already has a child node of that name. Renaming the child then would
> change a path that may be in use, so I print a warning and create no
> file for the property. I compiled the 4369 devicetree sources in
> mainline and found no property with the name of a child node, except
> for the one that the unittest has on purpose. Is that fine with you?

Yes, we've long discouraged having node and property names matching. The 
schemas don't support it, so anything modern won't do that.

Rob
