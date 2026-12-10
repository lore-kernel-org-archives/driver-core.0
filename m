Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913309;
	b=AbfX+ff9h5KCFgWfHyDWKOe/ZQh5PaR1qq3BQGKRl2glNe4qJqvbD/8sErIg5YwUqkDG
	 ZR684u0lKqjZFzdc7j55PhspUPLnhxT6WQf3NSIXXXcoiRpuphl69GKe2vO7azMiGO0bk
	 MD0bczJ+34y28axhlPSrtjqx+sxqCGjkoT3YJcnH1rp1pe5cAKgvqlpdee1zEceabwRBs
	 2IAH2OEUVZ2GTDA0y9ftWcMIUMDWUMBk6oYxESxmaURl1iLwl7zDUrQJQWKLHfz89HAcO
	 eCimuzICxrm9OFlGd675uutyjgik1wKnK8qQtSjCZ8EfsFphj0t1hKehYoiaghPzMVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
	b=LtiuCwbJAXopI/YGSdjC+FoCffSmMibNbo5npcrzjfkVa36QWPWu8x7iwwPsGEO9+ij9
	 l9xA9943sfOzKm2dkKOwZCizfO7lUg1MwKQgMHQbBpBFD8dE+9Rh1q/dyRscouVlN4Uo2
	 zYL8dTwRuRsmMqVxTBw1UXRsgxCL25DEX4JNEf+YXMQvsMuxLemsYjhuejbpUcPDMFGE1
	 rnxwCsgI11+Pe0q7pz8cSGtl/SsL82VNv766E2NW5KQ2CCwxUhxLbfeKANBjRjdPIdvH4
	 qJmKPQJl9gVHhHhV3hAQM+VgJjTWmi4lIQHN0a7BLGbE31zapN0loAGDysDem12gqrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leXpgH05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EF8606A31D
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 14:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09EF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leXpgH05
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03d37ab97so3343261fa.1
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 06:35:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913307; cv=none;
        d=google.com; s=arc-20260327;
        b=RCwb+/7XkElaYAwWCMzKsS0z6SIKA1DeB38OPxlgWfUiHi97EjpukIN/qML05ja91T
         C9XeDSgxQvar8O4V+Cr8t4DiK8cxsUkNLhbSrpIOG1qjzqaWs2Y5eG/N6nECWj/RQ+js
         qfZPxvOQg3xNHyjTKJ4t+IxnB5kzDcGmRg57y/9/6kbo7PpdLRHwODbRbXWQFSsG7NBJ
         A7HqF52k4vvcbeKtgH0iA480NgVEvFUT62i7T2vG3jUmICYvodjQ7rHR9hyvuQltGz9U
         ZyNPtamAMvOBchbtGy3clEK/FRNXDknt1EwNmkD1gnVLeM5GCnoyLfu2KwOUt6EXH0YZ
         tJTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        fh=ijMECrDmhnmSyehZrsxEN4frqhlKX8YsOvmy3B0EWK8=;
        b=GD4GcPe/p4U7RZDCd/8mTWRvd7zMDgPzgxZzP1/R8cQSx5B3zzixgZRCHMQ73N9b4O
         J8dkTJko/VOh1xoM9RMv8n/Ya+HG2zEKbdroNt+eTROtGkI8T1VR8XvCOWMu1LHmn6I9
         ZtHcFag1qLNroyCMYH/1OEZcTjuiqb6R/WY+OYioz5DST538fFMIsbAMKuG4l10utmXQ
         asMuC+NBsslXWv+xOc+YUHqJjVqnZOpNVaNe+sLs3IOFuL7ieTXLyfwcDhkBNt3iADOS
         t7jTYIXF4V/jhx4rGLgq9UgBWiHQ85YMC4kNdayqaPdZ+Qy3ZAoHDozJryZNpx7Wg1Id
         QO5w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913307; x=1797518107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=leXpgH05tt1RBObjYMR/sE4hzO3oUpVY6TyeAKpk0yeu/S1ZzMCIcr3fNxJ2TOrU4R
         9QnQg417FsFdNtCEWwNc2t3M+yC0bR8BVP/3d0QvtWro6antnjT9i2YsHH+y+HLWDuHR
         yiIkKnNC/iRvAAv2Gboh5b4qkVDDpgjCIY5Pf6sgESiyj8t420IePQtnmCL4e+nztOnN
         wWKhUUSxA84F9ttT2HAHTyItad39TqBVHPzwjCeirDOrVZW+HDs6C+XOvhtP9qjoEaxs
         K2r0VPvPFeGiUteQo6Xruthfas+NSuAvm3lbJDjkR0Yx+DIxsf8W6rae2pp3TQc1pT8/
         hU7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913307; x=1797518107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
        b=uTv7QwHBQosN3b8eaDH622VpO0TQboL+nM5+rptZC2TNgn+YCxM8dRrmV86/F1uIME
         qR6MpCnv45RVPSXOejpdqUpqgzx4HJTEr4vcl4p39mOXpbRL+kjuCYWMJw+kW8Ao46uH
         zV9Z/6YSPNabJraps54TM0TfxNn+KhbNQcowzmWYRwTKNm261OCmdbHMERhC+sFVjqAB
         oe5oUmpABGnq205BldVUyiY4C7TrQ3COFkoOqndKhpTibIWKlNbBqq8SJWjh2AecW8bN
         rEC736Ba/jdD+w7/HUcgULng0703gAbKAftk/tl8j3doPJEfwupSM8+1hDDWK5M63Wyw
         86wg==
X-Forwarded-Encrypted: i=1; AL+hErEnXnByqjb5la23ZKcoZ9c4rGa8lBAO20PGj9gW7k85LC4axOVe6EQ8DZk/mOmwlOodt1jlxjHUMMov1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeNYcVlBU6Az+YblxMX2yo8f16CWMwozuiPqcdvozb0EiquIb9
	w70f4COephf/6B+/nYpUM0jyky88QSBQg2M0GE0cnazL3guxxL++Cv2vsQGy412DHd0e/6PoBnp
	RMBgVHT5J3RnDiQ/EOZawe4z5dLZ0KCs=
X-Gm-Gg: AZFdTZeoab7XQ7fhrZ/H13Ml6F1VO0xNKJchHaFVOnkzYZmfCtfFTBmmeI6cLCBvEHh
	dtcmDtLZtcxI0ELSii5kRcbkKaLYkJeMhd8sHji6KnT86sHWgTfcCVulHazBxyz6pjcPe8Cv0dh
	yZ910FG+0xkBjqCjeAiOfPN1MbUc8G0x6SPsA1ncOvbTB6RUzHAeDLkYZy7FfDmC/G0Te7RHrWA
	aW8r601mrCw9UMYsFBX2dGDX5vK9qIT9UtJi1h6lVwaKyQqdLygGNbf+XQ4OBVnhaPcN2+B58bn
	IeNaXNSGoAFDqFT2L7oMzBDsA1CtYACG7SJu91j7IY54X4GMiKiT6sngF8gYg8JrjclJyFiVAyz
	YNzIVyVt96mhnhndOunMM4lNPSzVbO7BRspOERJeRMytxVkpiUx661GQ0yfTwP65s9/7zR6zR4E
	U5ZpDUMBJauwdDC9yDLrNbVgk3Us898ySXEmpydr1RXg/DJlUMJvMGjCK28b7HKAWKxtGlF5uhG
	1POaa4qOgqYbW2CH9WjXuq/oi3xv4DNb46OvvicqphlGXCPVOOg7NHkGZwjPXzAvD1QUQJNgA==
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1415699e87.6.1796913307189; Thu, 10 Dec 2026
 06:35:07 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 15:34:55 +0100
X-Gm-Features: Aa3M54pvPRfovM44scXWA36Dn-9cp894R5eX247cFNNPJXkjE9NvhSFmhO7NDAc
Message-ID: <CANiq72=Yn=owcyTGm9bZtW1ZMW_fggsRu2dGH8oRZRAdzyiukw@mail.gmail.com>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:30=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> w=
rote:
>
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Sounds good to me, thanks!

Cheers,
Miguel
