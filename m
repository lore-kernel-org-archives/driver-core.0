Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276722;
	b=ynNLp/ap/5kwnuR06kykxHrXulugzwA4yQmTM5byk4yqBIRpTs01ugvR3IU8R/hqhhyT
	 Q3OCan0lkmTMlhhQEiIT8fmUEk3IMNFoRGV69TVIBRlTh783RrzZ4UJCAROZkQzTUAxZR
	 LNbcJqBWfJUrQACmLSYoQ9MqbPHSWFqJG6pKZPrI7BwUFMYx8mykj0p0s5z3zKMdX/JGQ
	 YYb0F1pVB27O2TJng4lqYMCLoRyu17R7gZXj0Qb5IzDpsfeNmO/RQcOrgwKHZ6uwln3uU
	 5w0iActauEHuneM9lYvYq9brPqy8OUM8W0CiXneLSyHIJEBfNvFWYFxVgmQqtZ+WlzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
	b=01QaMAT5CM+Q//TOfgw/c9LN/9nz7pKokSB/7psmClk4uQyCFYdkB5W/wMC7Xo+FevJA
	 QMAziNUNhq46wkHLqFpa4K3bkGZ/qyffik3+sxqWG4vcZS/9XO7AsO0ila6CzFcd4V10D
	 mZI4/Px8zgA7TlYPL/r2TUgwdPA6ZFzrLzsMpiU66CNFZedtCTKW+OehkaP6oD2CGWsHO
	 1DjXKaRjjUN3LN/eMHhvFQmEepBjSPmfmaF6GPh9PFI+ekNFCEpwbwCiCIrEpgSSKEXfr
	 gn6p+CsGmJZIB+XzYLAtJrpqNI6bc5Y8OlM1caVzbA3CrursgMfA0j4RJQZ+wgDIJxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNN4mjgB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AFB606A33C
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AFB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNN4mjgB
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so781fa.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:32:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276720; cv=none;
        d=google.com; s=arc-20260327;
        b=jnhXfCdVkZm+Sk7lJzsRK/5cVBd0VNu7iSIUJb1aoBzNDmigNSO3+aFjmGhp6VDmEm
         z4STdJCxRsIFLJ9UFLxMxcUE1m3m9JsdoX+trBYoKclvWAFtBv3TAWMONke5YYv7CyDA
         zYUpy9jyKP4b0QEDFCERyIaTsvMHup9p0bY61fuSXfiNWKOwbTM5TfYEXdieiNO9K7hM
         kgnydHmsxm1xf/ikLZ3dNt4ABrDKn0SuC1kkfD+dpkqbutvbF0XbByu/iQLNR2dvz6zD
         Qx8GJ+kzo5NE3WFLn7CVUJyQCSRGrgbmMvC0iCeoL8gXzHrYYuB9L/2FSpeY8saG08R1
         n1Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        fh=LSxy3IsmO/BtIc5ulG/IyJ3DwRDAIlvR5ExgHvrbjdE=;
        b=DkaPjYpana6+qOcMk02E8L1SaYRk1QPsDx68ddaem6mXKO5Q7UV2qokrbJFi7LQJ9G
         3X6aiVhuUCGU2zfeozcFl5t6WrX1wXMBQEA/B8Tez3VsZ20wPHCU3/iHKUqaUNNRrSdP
         89y9k4gB0JH+OrqjOEu+BBhATvfU6LdqbHHRWMuuIDX4w6p1jU/IJ9MnUdSvTy7J8FlE
         eYJ+d31iimkRlWanVOvFKYen1aHjX3/w9/TB1sxPVE3iz+gOyIo2EsJaOd5vyC/KIAgZ
         R/cksv6oFBTx077kl7UMyKmrau3ix19XYeEWuoOGFo6ZemysWsAqANjibfclLMi4OG6G
         AKkw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276720; x=1797881520; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=fNN4mjgB1/gLUJcPpVNkBxQSI8axMRQk72+JN3BZWH2+PmmhFC5J4ZhL4YqUahX+Nh
         BQah2zXRpuF38TXBKDQJkihzO/0xuvwaKM9jhjb5XZlaJDmREhk22/kcQYug+wKVuZWv
         qgXPjIUnh85A7wj9dAHxodlwPIsrn7V+RtKQl/3dwGFXYezbKZDJxbZQ4Etp2LYHpyFC
         ugUWeU2BYBFenq05LaS6qVW50rGDVIpsV9Fh4fCXJewUpMdZTOy37w15nJLCNWVkT2xj
         XRJvg8x5XDEL6gstXSEnWgOexYeceEPOOVzhrjlH9ZDR8xlo1bsxie1sJzNDPyT9xqUL
         i0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276720; x=1797881520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=bvXVQLLHnmj7T6eogyQniBNL9Rk4QLycBgFGCv1GtaDGe11u+7l7Bpp8/4MeGyLVKF
         CvcpMiJ7VZPv+ynjBOCEL+hbRPE36YPn58sw9yoyUATUZI5rfSXHF37DMV+GTyFdCX78
         PRB0uIdQiCDYwiXYZI7U60N63eCxDPemND4/QNr3VuhSjXEk7VYGJ1TQvWi3s7jIMlg6
         UyowPPdyK1EClNdTEfybc+AqdX2GDCoZKl9V7upAT/LNc/mWKhHwW0hBbOrvlvJkABNj
         FMqeFvbMdVKBKSnvKnuEF6G1amYyYwFCuYA7YKuRjQovBzsjGDV0/BTjka2ewLVf40MJ
         Nyuw==
X-Forwarded-Encrypted: i=1; AL+hErEOTWXvNsTS9iC16OxdxSV9vdK0jU4ZEvh3HCXC10mKUp28Q9NDaEbLL/VYA2hFf1Al3XRAIq/ESpSOJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHapZICwnRf8cy1f3K4bvX1GKdkaIPNtNr/nSuv/32OO2MldJq9
	na3b9oqh7Vt2tiD4023ci8UonkBgT/jUgaQGqOk6ca7uXwaNfvUnpMWUehtLdoDKrN58pNylEvM
	gPmHwFzG72SzNQgKvEz4gUX+vaJajEWM=
X-Gm-Gg: AZFdTZevxwB6/5VAA8UkzT/F7m6kNTnk8sMGy/WlqimMQhXFEmKoQgHSjqMfRCZrUmx
	9Z+lqgcfwIwDEqvG19carIyZpFh5mATqGHsX25YaOyIu1xGiU0FN3hlxb8V05KH2pUnZ3/01Dna
	2Oio2NFlJUzRM5v6O6/E2xINwH0FivRoJ/9zoEjK883uK1i2RAdWOhk63wod5zHGvNUhN6XYJSG
	NLNVQGhNin3W8IsvXjocACuEnhLkCuvPxM2F4k8uhW4i+rH1pAIAjc1JxPvZtd8V+YAAP641FI3
	t0DSMgqjUbLT5TsiuT4CCNpaUyPrEZYu9N/RAXCJTN1r6B9FWbcQYpnVVcWy9/8l3YeOg0+K5sN
	4l9kde15vhPfmsSjVZ76C1+QpbSDDS0Gk1NPUzOei5AuHm4LNxT0DbSQjIuYu0kkEI5okWNxTK9
	zqhKv5x/wbWCSYanrG4jXYS+KKYHwmPHBVaNpaKc0015FnS/IF+G+vxHO5Sz5XqttCzqKB
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr17501121fa.19.1797276719851; Mon, 14 Dec 2026
 11:31:59 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-5-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-5-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:31:47 -0500
X-Gm-Features: Aa3M54rNh4UJ0nX4avBprwS3hzauA_Nd3F05uuX6drfkAh4ltGK6DJ0JE_-p6UI
Message-ID: <CAEdQ38HTisdw0RJOPzLNP+9fWwZH2J3ZqWBy7O8eaGK7WGAkHQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] cacheinfo: Support higher level split caches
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
> Provide support for higher split level caches. Cache the level info of
> leave when traversing and get the next firmware node when level doesn't

s/leave/leaf/

It would help to say why existing users are unaffected: they have at
most one leaf per level above L1, so advancing when the level changes
and advancing when the level is not 1 move to the next node on the same
leaves.

The iMac G4 I tested on has no l2-cache node at all, so I couldn't
exercise this, and I don't know whether any PowerMac actually describes
a split L2.
