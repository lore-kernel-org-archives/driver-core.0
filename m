Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535155;
	b=S22v7PLHhQcKDIxuuewBnAG3PS1wu6nOsUa8/fJWwvNGjEk4gtBDFuhsmEPxXUgEdREY
	 zwyd7J7uDKp7lsgafW7ynlnHO1oXzMexgbwgN9lEXwNMeLuU+hiYwNOR/RNuknwBZVr7/
	 lyr/moeABdNz4ERngI09Q/RHjbbLD4R1EQJteOV6hEsQ6br3cb9XBfyJB0LVCVGet619p
	 rxXM3GbSbpM3T4Sq/9i0QnEy+WeB+LkuQkYJ58AwfD+5A4EDnU3piiEttxGBlWFiDAUn4
	 ZMg2fKWWhiYiJDaEWb6x0B1nTjaFlFV5LboL6XjzVSYUVKrp3zV2t0SolfSRgWp7Gpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
	b=PN5tj4pATMpPbpMNXpQ2KadmGCOKCiYe1S35EctBgN+qXamdm14DQFWXg2TLrQlDb722
	 i1D37x3TddoqtyK9qi1vy5bPKFXUiNdMLyWPnYxoRewKfJrlcemxE4kXqRNl3j6e8pOqG
	 7g3QVRFHIVDdrC4NEU+wARF/ptnWQL2KO0ahQeK9dWNYMRmEHXWn1m1Jk+4pNHdppqDBH
	 cOV1s/5PB3Cv+ibS+AMRonlA8KwZ0BHRma4cfSiZyZ8WJeNWiRrZEj7BJVWtXn4nwHJqh
	 GXLi63vhcWCTpBlRrJPHH+gMxerllnpWH0cm/OmUxKcOqdSQtBIoxLe/p5xpDbanm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE7+m1hw;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C7C606A31F
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 05:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE7+m1hw
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04fab527eso21430245ad.0
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 21:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535154; x=1797139954; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=zE7+m1hwt1MZZLK2Afv3JU3S05CJHDMA6w3hgnn1LCr3pyNX5G3JdkVULG7ZRmlyI3
         clGpxMeTOzXxVc5iowLIWMSmnbyjTErJ3da4SZitPnXC65jyZ3on24GaYT1qAw6KuusK
         VT7KHNl/tkmiR0saS7DciDI9B/RmvfxjgwQ7QRUSBgApS90wBjaOESw9kgXvatTXU49N
         yrwEbAVrijzFoorQ8Zj4EFzm/rk+lD+EyJgiiGs2x+vN9AAIlo2hyKXbLZyQoDoZez7z
         P67YEu9f35r2EzKP1gkuOEeDwwGFXjgaIl93taq4QogxOd6JvRMsNV+/TbVczBq6jjIi
         s/xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535154; x=1797139954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=HWZwoRrBgC89c5F76U8sXAMAuo0SJKPj0UskqX7Msprmjsu2V1Gxdk5AWQA0bj32FM
         SseWKmR8cc2m5ZqtF4H6PcZYr5mFHWxUrHay4YMgoYwcgARrJHFb18tUmMMb0S6WSAmh
         iU8kZzBdToH+9fiFaSCkB5qsjUqTEzESmmeRAOpCkK1GoTRC+xg5S8hEFH3oeua6Eb5s
         9Sk7pNx323gt1eaFfbwKIgA8Ifv3LlsQFDL2fnAoFwlQX5tGwpgRJtdbu782a2t8jszG
         OSkeYSOQPtKb/ZyOU7O9IgjVqwinHCdUNMnOB08jMsfrACAKrNBNuDOFnaQY6iRWf1Df
         dI8g==
X-Forwarded-Encrypted: i=1; AL+hErHAi791I28OOr4CcUEkwdVu1E6Eyo7RApx9VMuRLAOaO65ZlgWD8sT+V3cun933Tdjcd21E1zqQBlUotw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFi8U8YaP4DQ/e0GTx3uadQALSj9kk7QWnBb5ZH67tmjIGVmM3B
	SlCP4IsnBmmClQHWkY5z2W07uFyzZjEzmBXsaqFEAhp0v6GHIMnB8I/j
X-Gm-Gg: AZFdTZfcMSPaOGAUFcmzgRqm9bfTDO9keHCyo7gMajGBz0lGFGEQkks82b1BGrdH0G1
	D7rd4VO8Yg9HCISQtkZINoEIlal1d/Ql6iFfbC7Iwz9Fxjf1u3pXb9udfPnJxKc9IK12pJGIov4
	ovSvEPX3UX7LiFtr+T8qJeFkVvvfXJEijtAfD6EnG6sP23TdRovk/wkWuQbcdwHYOCTLV2KDWaF
	Ti5w9L1bpK4EFxUztpAPrOAyWRgN9uj2lB+co3mlpGgHmFLKPaMhg14XMZZQT9Ppuf5EzkTmMDG
	wN/v+UOIAClEHWr76ndIy+A9E4ln2fPkBsOCjLZXPbmFhmbNK8EWJ9YE4Za4jujXv+zUXzYMzmz
	qjQPgSD80kRxmKJCmS2B4wlzcJftJ2M59T6eKcucVteNcbz1aFeFFBek64KNJ6bvuEovGSgHnQo
	QNSBtcEQm6OCSN1jneW2I74VlfkInzhHMeLsrY4YfkGUF30E/x/pLuWRNsRmfLCIEmFCwvmy2Ye
	LhxYrzTaCDMh+OBpUkvPSJcyKluGzARYtQ9dVtI8Z/Wm+juDRsfSXqBOR1cuJEuRfLsplN2eu7p
	pLNTQBiVZYt3aKaxXP+tfvYj7E46K3SvCxlwaUKbO27xJlp86YlZCNHuSrZ2Ql6f/4NIje3iYaf
	z8egHjwiVzPl+dFw5EbE=
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr77760555ad.20.1796535154258;
        Sat, 05 Dec 2026 21:32:34 -0800 (PST)
Received: from LDYT9Q2G2M.fudan.edu.cn ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm32811875ad.19.2026.12.05.21.32.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 21:32:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 13:32:26 +0800
Message-ID: <20261206025500.37999-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com> <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

The double put would happen if the older per-codec match allocation
patches were applied on top of this core change, but v3 supersedes those
per-codec patches.  This v3 series is based on current master, where
pm4125, wcd937x and wcd939x do not drop rxnode/txnode after
component_match_add_release() failure.

So the submitted v3 series does not introduce that double of_node_put().
The old per-codec patches should not be applied together with this core
fix.

I agree that documenting the ownership rule would make the contract
clearer: once compare_data is passed with a release callback,
component_match_add_release() owns releasing it even when adding the entry
fails.  I can send a v4 with a kernel-doc clarification if preferred.

Thanks,
Zhiqi
