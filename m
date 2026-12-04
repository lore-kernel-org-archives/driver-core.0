Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369344;
	b=rl+dzfeTZqkeZShqJgIh+p0pqiCQJh71lu3pQ3bOEtT9yEPt3QeS9CjScuJ5LS5B/h5K
	 EP97JDWxSxL7RnFyJ+FEhk2GruS1Da1pbk8g5pMk8/wfze0ol6K0QGn9NLBsdST32cilW
	 ftMm8xjl9xTlVggAnNrYOHWHEZubhkzVDHRIr/DHgiXmOE9SAHZFby9jJpEkJIFvn4PBk
	 6haw+POpph9tBOl76M3DGvNzQOE0Gqeiq2F+3gVv6N5lldAH3qMrXhGuaTfd7ZG0oy00y
	 zu2cx3K7DCUMU7kYFEb6a6ZUBDVVmARV/ht1duX6p13UJ4koezH5mawe4zh68PbrC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369344;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=X3853IXlMcZei9bW5oXwVSXs/RWixEDu0HGbGk1Olbs=;
	b=1rDu8fwjR/psqW4tJInW3k61YfnS/lci7kmLrkqojeSfkV9ptqoJD5YOBw1rAL8DCxSL
	 qsncKSPuVjhdSxTUsUlCF1jTIHpCeHu3MJxowiWrAq6tPt9xeh6gCcgknvaf8rVTpYWp0
	 m0OcvtMvkwxJDOF3SVXxaMlZuyN6QnrL5NqsN5mq2H8AyGoi4BDJHrSSiSWpyIR+otSeD
	 m7sVNuC8VvFYcX09US39xtG5kGPjwYt0xGx5JVePEwo9CW2q8lbhn0rYmLG7VergxbPwF
	 QcxYx7TIFqw/0cxRhjONHeSXD5RQRRlHtBypp19BCzEfgkNDvSCZ2UuOt+5HVlotVtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhpqDo77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DD1606A322;
	Fri,  4 Dec 2026 07:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhpqDo77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954641F000CE;
	Fri,  4 Dec 2026 07:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369343;
	bh=X3853IXlMcZei9bW5oXwVSXs/RWixEDu0HGbGk1Olbs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZhpqDo77whcEk+pWNbsfbDGsuiE0fMz9k2m3hxEyDtryvmykTEHysxNXAMFrVu7kI
	 LefkZgOa13v3CJ0/QP8iGiY5y4oD/ROpm4p4ci/+vE+cnr9HEw8+TZJvpvIadk35J+
	 GMSBOdAN2O37eLyr+ywK053L8kD4YeEhE4DNhRnQl81+MhEneT78frktV8IsQeUYYL
	 wY4A/r7O99hvq36vVHKZcCRUoDbKE3M6mzPr+C67hV2dxgE2Tr4RBaoK7vBhn1imvZ
	 +HTa9N/phopAGnXWyxBdiapt1MY4hwU3NKcawEK5IhhDlJSJkoNvlOotYJsRMPxvje
	 I7oJ+tL1RRu2g==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xZNj2-00000005uiQ-3Ukh;
	Fri, 04 Dec 2026 08:29:00 +0100
Date: Fri, 4 Dec 2026 08:29:00 +0100
From: Johan Hovold <johan@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Dave Ertman <david.m.ertman@intel.com>,
	Ira Weiny <iweiny@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of
 class and bus_type name
Message-ID: <axJrvJVn9aWv6zNn@hovoldconsulting.com>
References: <20261130225340.96859-1-irogers@google.com>
 <20261130225340.96859-2-irogers@google.com>
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com>
 <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
 <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
 <CAP-5=fVOXVc-52NT3DDZZsKxEyQt8v1YqhL8_S0WABS_ru55RA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fVOXVc-52NT3DDZZsKxEyQt8v1YqhL8_S0WABS_ru55RA@mail.gmail.com>

On Thu, Dec 03, 2026 at 09:09:36AM -0800, Ian Rogers wrote:

> For this 3-patch series, I'm happy either way if you/Greg/Danilo
> prefer to drop patches 1–2 and only consider patch 3 (fw_upload_ops,
> where cancel/poll_complete aren't necessarily exercised on basic
> probe), or take them as-is.

I've applied all three to driver-core-testing now (while removing one
newline in struct fw_upload_ops).

Thanks!

Johan
