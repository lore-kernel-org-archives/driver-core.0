Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894071;
	b=CQ+Vf5Il4XUwlEU6dZad4yskf/IYurpxPa1KmWart3Pvey+9b07R+ErZ7HSYHYsUPXsv
	 ROtLNmheSxAeYbOFbHvIfGsUgo6gJiOczQH0D1uG2MAOj5UdyqodUr+Db0pkk14AK/try
	 ZXoLJ80UXK09CZEhYyoyR0XHqP4fDIkyUtDrdPA9AyU7ThheJwIIJFgeLob1zjkgT/IB1
	 MIeSQM1H2mP9q8gJK8v7bcuvietmGK/EMTPEYAOFRGf+vEqs8bFZ6cjDLOAo7ioD0zPSL
	 G2RUaf9KNV8OpKiyUByMLDr2yGpZGi16srkxVcxKN15vio0Fl/pwQZtn7+3pmvgsi2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
	b=TJl+bsBUOY/nR2Hqp0F/J9YzZ0/5NpNL50Aww6bHxlDgFBTPkCWQq0oAbxmhG6Rk76RE
	 yZ260ftqoCXB42tApdHTxDjvvK0oGoBfptTa8Qad+1lppi8OoDfOdOl1Lr/mRG7UCv2qI
	 Y70ommsRxFh8RwRIzR2jLeVNSzREwqAssjn8OQXvj3rXeqrrpI9inERs8A/pzzhoNfpWU
	 lMjndKm174YGq4EKIrhLteHPSdyhkWr73e5fOiFSlFF10VhtUSzg96i+dAPqy2XCPUiZq
	 CCWHPfNM/fYgEA0pLEQH+f4krW/lrlC2Y0K69r+QDbF80eBfMup0SWNvUuIE94wuAww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMpipiYH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D364606A32F
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 09:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D364606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMpipiYH
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b02a46b889so1918201fa.0
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 01:14:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894069; cv=none;
        d=google.com; s=arc-20260327;
        b=p4WPLGoiCSyOTdwV+uO0LQbVzYhS7t8mp0Cz+HTsE+LiWEcUgweXaGFyl4+Mh3NT6G
         03FaIkxLZNLs4D4ZqgO5fwU+SWvN/4tIDS7dSnm4Yao1+l/ooTFX7P0ZuqHcSSM+GBTA
         L23h8E1or6ZHZXuK08P+NMHhsCgnnhwWJKuH+seo5DbpSY/BEysYGNHhaN3L74lls2MB
         QrNSISY+CnmMYY+oMtd4yyICKhoHBvJ5CWQL8wG6Gwhr9j94mMbNU/9WYBGBVvcxZko6
         0Y2wMHW45eKpmC2dhaiUkRFBSIzPiZqT3rO+4IA+JTYdoaRikzxSk79WMonsV10iaBAl
         zMWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        fh=nVZUMWk5KMs0Pgwtqr+ZY+Zz06j2g1vBligeBSvm+Go=;
        b=jCJCbSnE83rHtbNv8A4l4lUW8QnYRsYdXElmSCYHbFEjkwSRl7Jw7K4sXSXsJfyiWZ
         Tk2Mdw3k/SBXwvYIYNw6+fzigMXMlvfkWBkUt5MHfdkXj/gmgOOWdUR5Oi2moZavuOdy
         qQa7rluBD0UEAJsH0tlZx1pKtoBcm0WTIGY7mh8cLHQValCXgRUioIM8Y9SyKkznzlRx
         m0RIS8BVj6PGqZBhHm2/7DcbWL+RPsusHLTHkPBBgRhajcRovwgPWcr9WAJKyGspybFu
         uLKae+DeEIPiMYjuYAD1glvBJohDVAVYePLdK7rfmhZJGE8lffNhQkSvS1GsBB8B5Ayi
         DFCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894069; x=1797498869; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=AMpipiYH6wf+6/2WVwY19wrx4+vLXHEJRsByQXMLFA6C5XUfgS6s/mgChoBMfBOcHk
         O9ntQDB1Uvo/r0WizjHcGl5LzeMYeC8cwtOExMAh7H7umER9OrhhqOAbmjJRJp6nG8oy
         5i1dUbROzdvJHvKhFR2bj0UsdhjkySFkaWJnAGChaW/6uk6jyJ+esbDvFmOHPG2/PO46
         FhRN/1eRQHz0HYEpiOm+bpO4xtMeCOMIJE2tued/RL1IEUDh9P/kDFvH370c5Kv6IePz
         zeZofthEcWXFEM2qf3E4jFvx5Wq5DSj4ptACeS3CvxBMJ9u1H+lAogx27hW0Jq0ME5zc
         +KYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894069; x=1797498869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=ZZdQGnmHumQ9IsxburId4fg6mZTY0k9uYzJVZ7IU0m28c+3z55c/LrcF+NElrwsJbm
         j2QkEcdbBkUEOHN+H+W4056BdFG7IFscgNgOI3XRZfiTlkwkdWX3KvouYrm/BdEbc5MK
         eBGEtfLil/EoyHsYeNYXcmQMhJ6QRh1hQpr+MCYZUk/cqVA+2rmnMbCWBnctq2E6OvCm
         H/aW+FcuYqcXn0mW6dyjp+hvUVrtghPAL9Z7RIDroQeYJwyEeD5xucvep+jK+b+98wRm
         ZAzRgMHDN9KxQvKc5XO57ZCnKzh2KJ0Dk3Or/LIe/L3yzAdz5P2ibcwKW5vKPvV7aCoo
         nppg==
X-Forwarded-Encrypted: i=1; AL+hErHKh9RRot5qWECHHpjsXguJ1LvsYgnuA/1xmrkC2WoOJCvN1wzPXkdSJ1RYQaf05f/4nza4u5laH+bLTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlJ6RxDbiEDObgAPdXw/wyAI/jYGzL6FPK2KH3rOhrmZv4rXdw
	nfkmFfc49WKYeh9w+20Z8Oj+EIfIlXycpBF8q6qOBUm1Tg+Dtk1No/KbszWGpgOfpnY/3yuT0Ab
	hUbiV3HdyWVXkk1XrKXnHR29swC7xUcg=
X-Gm-Gg: AZFdTZdecOvr8zrgJJrtm7ui0GoY72QY2OvJ7Zd5Rstrj9ReAQmLWKyUnBUdypZqtyf
	NjhciOhL+Y915j25iqso5hEQwHPHmhuctKIfBPIN/OyUFMPGjjndTUd7TRne+vTmhkqvpvKHj9b
	TkKxhhoVTJLasSKsJImLixHYxWedYyST7v8uxrt7ArIpfXZUJPvKGqSEpr6xDWPJxWredfFFLoD
	tTHpf5F0ecGYITSoGVoHNdUkHIE2QTSheUEhmggcA3+Tl4U/3nmJFdskLJCMwCkpCkYayTdbOiP
	1wq22xKY9O9I0th5MjYQsV1gCiu6Ou4kTJqkjTwcBBXWeJf/yIQGd+kDxc8ezkfs7Nf8UbZdiWr
	NWoQgzPcMk0RGo2kYsGXRI16g0z1aDAmL4eANOm+d74PJXRIZOc6EEXZ9MGABiydJmWnUFbpZnZ
	MSwo5p3OVeK9UWiLS6he3i49Ioljj4usypuJZrjVrzFwSt480HpkZzRUAe1HLRZrw4ZBCJMDPKP
	mfnVp0L6wBUCZxlPsun46p+gc95vsoBOPvJCLSgGlRCKtp+FyQzq20bG0/YCVM/OVhOPCjOOA==
X-Received: by 2002:a05:6512:110c:b0:5c3:9015:7730 with SMTP id
 2adb3069b0e04-5c3b4f4b769mr1632106e87.1.1796894068555; Thu, 10 Dec 2026
 01:14:28 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net> <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 10:14:16 +0100
X-Gm-Features: Aa3M54pMSJvDwboxPshrq6HSnzILZbrFPpp3J-kInNFmxRJjBE9Sy2wt9D6OVic
Message-ID: <CANiq72=A1STN1L=UiVD0hC6jttFv2WU3YYa7BWoVCyosP-jrsQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] rust: build_assert: remove macros from crate root
To: Gary Guo <gary@garyguo.net>, Luis Chamberlain <mcgrof@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
>  rust/kernel/firmware.rs     |  4 ++--
>  rust/kernel/num/casts.rs    |  6 +++---
>  rust/kernel/sync/atomic.rs  |  2 +-

The changes here are mechanical, so I will take it, but please shout
if you don't want it. Acked-by's are still appreciated, of course.

Thanks!

Cheers,
Miguel
