Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276659;
	b=EOgenMJifotAnA9xmDcqhboGhPmB7jllFz08XUbouW4wsyFnYWgH6T9t9w8lQA5vvuw6
	 Wjzc81zHcvAMDYIdsatuoARYp2eNYzTQaE388ioSLdry9sTrJzMOOh2Ty1/j1QwlCtUn4
	 ir+halDqT8sfDHIfDmjQ6avG1iht2dmz/KNMxXPyF96tF1NEr1XpQavTM/3Lf8+DBGNRp
	 8M7n3xV6FWOp2/cHypLzbuEghEYNFU4WX3jm1hixcg3kG1FlqPBAysF9/yBy29PI5KoQm
	 LShFgsTHeDTnSCsSsiIpHGAfM/RxirXy2P6AFPE6vSc5nCZSsOOY6WI6+MPV+8CVqzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
	b=DSoHi1ub3GcyaMkxQbEgjJfsOJWVWzDD9tmObswBdwz8Bc511JzXnxFv5E7ex5mpo79Z
	 aOKCf2ikN7SVOgVJCaMpe0QMgSoZNXDFD4E57lxc1Jc+S2XRhYPZ/6FRjs2PQ8T2aSUbb
	 oGC7LSLt8bHrIxkCMcxacoDH3G2pj+javpWB5X+Z9l1xtWB61cV4JS8KmF5F/zRWtkQ0+
	 SqNP6U3DWl/ohpNUXCsD7d/HXRpgKR2HhTDHQzm7QkkjJGfImx6WdyV4odIjs79IgGIgA
	 lqeEYXeBmQgvZp/3j8HC7C43yKU+CgXRkwlYnZwMCaTJJe/XukputsD3zk/8clbXSjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPKzB7JZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD77B606A31D
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD77B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPKzB7JZ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so3027933e87.3
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:30:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276657; cv=none;
        d=google.com; s=arc-20260327;
        b=bTHiv5LtxASdtLdzvlxbOf9pFOmQdL7pbBsuzgIhjlyJqmuzGjGOWGpS0A7GxKfCIU
         Q4DxmFP+rl94eQDwaMfsF3iGG4aE5kR3NG3RBwK4DRYTf0hNk1kgpc+zJaGt3r794kZW
         6xkrOeHsnG0sR7HysiL5/MwTIQ6NrwBpedbhbL87ALEgSK6QaFCIkX14buuQU+K9/Jot
         hem8kohlwde7bwVoyrkRlI5AXtbaEvdSubGFmg1cvEWV4q2yCpKC725GiNEPFQhAwUD3
         IKKChenFVf2AzXWB5ao2UPXvypju/EsrcJc47v2DV2eWuzCnYiSU+IoOiBsBniixYtyM
         C9nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        fh=q6YhohJ253j1Kd367/IGE6esjHCXB8KeL31c05rbfnY=;
        b=Z5FxC1Qpk0gULErYAadWBPsV9mRXdIr+/OZLHDKkEddAvk4Yzsh07raE9f3GDOV8QH
         AL0e6kO2fQDZpodGFlF3N4jE9u+Fw3qmX11MNdaSvdc7sa6hhb8Y9SNxX/U4KByu9wDM
         lg4RlwCHBR+Es0z1gLUPu17XKZlMpyy8g6gWyzxfDTN+k3g5U2uVR0OHrefiA3vgOpqk
         q1NJc8ckffcMbzqJeoG+E4ItP/kcUNSYSztMZghbsphNpcyQH1kMbQGaakzzka04lYtg
         0VtwsNiBH29Yi4U2fTXX8+PVuAXvhzXdJYowb9xY8N9jp3CLzSxAgilOsZU1cmxuBj9n
         UptQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276657; x=1797881457; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=OPKzB7JZ1AfORyO5xa+TMr35H7XO79qSi+NOXZGz0jtm1r8LRySuxOo89nPGsJJG18
         Xs7ZoxZfbMpmtWq8hgW11bdE8A1gj1vQQAJCj5L0LY0QPK0Nm+jLC33nJwocG9glnBDA
         St2quh9bsWGvtRm49LNWs8lytbZ9+FB0XTX3fNis+sX/gjPiSuSuGy8O95gJtdfSC0P9
         MST78ICFrt+3vN0fUBpp4cAXS7OoUYawGlukY2lpZsO7YmjQInrPc3iC2fp9MJeThjqV
         49RCJFNaIf6sqFsccD1lJhKJn9imj1fsc+Ar6YU+yhjo0UXM6+QbMO60JLvWHK+tJLJR
         xiXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276657; x=1797881457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=aF7a5bcp/Sfs5UFXP+OPlmhWve+N13gvYr7xmutbF1nWTn0JJi4EzDtB5DhCkNRwSI
         dh8LDqKLuPxQ6IQSNWbUdKlVfFCP44oHdvjhl9Rdcl4Nq/WjoN1G9wWfCOKCDXxK7Xsm
         Ck6ZzdXfCjsFHvnU/cO09qinzWH58yf3J4B8PBwNOXDw5Nu/SahSbnuqIGyFO48dcLFj
         UweIjQyN+tvalz3wzhPZLj5nD8/jGRTIAVa6bxuDqDtxqZERXc870P7bsrZGvgMJK/+y
         KfyVHJ8CvWVPEDHcfyMUMqciKokjc54cCBDLvvafIB+QbiJbg9B0sqKg+fK3hx6W18Ra
         qaCg==
X-Forwarded-Encrypted: i=1; AL+hErFXn7S9QNWUSagrAiILtvxZEYq3fNK8Mk00DsUk1pUkohz+50YRxGFXI4KRH/4RCLCeQyYCJNenGTR2WA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPHrClJPi+6BSL0IAK9KC1X4SnoPRzTLAQTA2JwM75TdoGYP6Y
	ylEdSSf+xSEHDKLykEaFNyVIHlhqIGZSwF8do/VNbTY6IljyTPebJi/A6s/VJRgDRiqyXJl+Lqk
	I5YCqZG46NnjKB6Z9qgj6VBESbfZlDCJl6qzDj7joPA==
X-Gm-Gg: AZFdTZeXqOCHFJy5NMZ4BxOTrz70080vSZjby2siIKu0g3fl6SlTT1rzpiPjgndiVES
	wy/d1dWSvdRGgb3LNjTuEHnXAsJLRWmntniS0BQW1GNgAm6evwWzkJfnGoNGzGJBzcfUviUddgz
	2/F7ONkp0jdtyjojxV6IPBuMuI5r0WVyn/2S8Q1GZjrVh8YAzsglOGtbNR+mKW6QD5101tMMnPQ
	8zO5+AEcgkLIPE9Cs8i32Sm9qRPPS+yOaQniMCqxkWAdU1YbNN+EyMR9bOyd6TCuqfCNyaXi92p
	y7JhMjik1k/E4XCWnjf6JZUxBj0Yp6dGNnX6NN5dKYUmKlo/jwWJWQIf0fPmYX2QGmbupaxgThT
	BdjpYcCCdAFSy2mytMbr9VdyqzlRmd9iPIOrgEaDsGS4UxBeW0RwWOTJsof09nKCSCfvOUZbOSl
	PJa3VuENI++9nMpKisUJmbV1O3EmLTVaq61ylyMvfhlNlWtL8=
X-Received: by 2002:a05:6512:2382:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c53e7a6231mr20026e87.42.1797276657031; Mon, 14 Dec 2026
 11:30:57 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-3-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-3-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:44 -0500
X-Gm-Features: Aa3M54qmcf5P_Kk0ProGuvZyNZ5_WXzPvSD8-rovcP00u5d0UCH9lUNshQEN5Fg
Message-ID: <CAEdQ38EOsjpYDx_fKtiCgX28FWtEkLiBYN0+gEFoRYSHDw9-Og@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] cacheinfo: Support unified caches described by
 d-cache properties
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> +     if (!of_property_present(np, "cache-size") &&
> +         of_property_present(np, "d-cache-size"))
> +             return CACHE_TYPE_DATA;

The powerpc code this replaces checks in the opposite order:
cache_is_unified_d() uses the d-cache-* properties whenever
d-cache-size is present, and uses cache-* only when it isn't. For a
node with both sets of properties, the old and new code read different
ones. I don't know of a device tree that has both, so this may not
matter, but it is worth a sentence in the commit message.
