Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900992;
	b=rEThkWyYN9mz1224u1L1YZQSar76k+9tA0N9XU/TyVw9dpQ4GtHYH6ij7t8K+bcJb9Pw
	 FHcKy1oCo/f7afwOd5KkrDynmfl+z4ypDnMq62yDZxjYKIpB8HB7kGUDjNd++Yeoaqo3v
	 EJcjgPPyRqjZqpqz8F7D0duz3cZoBm9adQNKCnHEd0JonnCf68Q/X1qFT4oaVEtGSrpsW
	 fmT+EoPtK9f3PKgUm3hc1tjpW2QjX0F/8sxaX+4YSpEKoRb6zgvzFa7abZ+S2/phg1qHX
	 IIizeiGoCKlPUqtVprOQBMlDchaz5Wbpu0DG4E9bRzsUfa049oD3Yb+Z7rLWEwVNT5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
	b=ScAtYie/Emz7ZIKm0IFRxpfvn51CsXV0mPwxJX2glSHa0PKWsPlNsofJ1NdShceP6/an
	 R3tu3HAHN22vemDMs4BBZzi80xDwLhwjUCmZT+xFRYqbah7q1fE1NyogNYIsZ2SjZC1q/
	 xr2Ft8cJOK35MqZqXZX1SXJDJsBgkOw2XFjbaciYSv0TnL+jqW8aG0sf36MwadpZuoSiX
	 DCmTwADl99rn0Mmddt20yD0xfPGxSHGZtk5npmRGu4lnFy11zRxfJGqhOh8bUCRJ7B2HO
	 iXoTrqNXJ1W/If5VH0ITspXOaNfSTJ4sqLqxDgepbT5l9S2f+Y3OjEb2xn/zxyXRXZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NtZotD2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B6B606A325
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 11:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtZotD2/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50aaad19fbso218488666b.0
        for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 03:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900990; cv=none;
        d=google.com; s=arc-20260327;
        b=fo1/YM+a33hb/MEAVUZ7PBYECrQWKF9uY6jHrRtEQRZFpYc29cS5h0puX7PY7M/0Wh
         hT9KbmWFxrm+e5RyNYcQ76urFPcvNC+pK/KVh2vcbfIgBc0ow5E25R1gwCngnkeh6iEk
         iJQbjLOydYyuL01aIE6u1pF+dBUkvEKbKsjhgraqfA4goIMjninKPhrRlZN4yX5nUG+9
         7E0XoZOsRp3quxdu/2XdJG+xe4BcleaTp1r/PxdPb3SybbjtsWiG7utIdugA/0vYHr5n
         yf7cNBYdHswsCASksshDorf6kHmywta8Y6r1U/SuZ+AmWsar0AE+VEpv+1SphYKtPlqO
         owTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        fh=O8BpCAiyuolZzeSJ18wpJAf8Q+csar5vXyk3mNpaRb4=;
        b=VdTpcaz+kDizjK/qbnr4PhecYmxdbK31scT234Sxw79ijfMnpsR9eJmKYZvifAG19A
         tsjF0voWU8d9dcCHqDsFXeL+nY2dv4fj6XvHu4oHawlyQSQWZI0v0f9r4yKmaL5XlgWX
         TL3yKEfgh3CgehkZ4jpXowSewnKZYto2NHLUw95l/ErtIlTvnMXEBjBfLHim9XlJaRqO
         NXneRdgq7YuiAglcIAVX8n6C/ttQO/7LZmKFz34bBffA4m1rCPx5JYZ0zWkQBctsbgJS
         FhKw8DzwsLW7zM1HBr4G9gkMCCE9yKiznp4lxIgsrDUgYmEZsxDuUeKJbQwr0xAOIk07
         POEg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900990; x=1797505790; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=NtZotD2/1UnW582V12uIyBpm+nzvhcLJB8P3DyH1DKFQZZzcDOuTYdkH1+LN8r3sD8
         ky5FqIeHGDe1yIYCE/Ahm+DlvflVyvC68vWcxMbhM0LGMbm8eX+WnN0NI6/W9H8WQ1fU
         LuwsBT4iSi5hIBHie36v/lO8ayj0rw0WDznehaCX2w0w0gFcW+CAb4DBn86REznCOJqD
         GmzpxevNzQmwsU7Kx4HJ090SxJ0XEKWfgUyYnsXk5BQISZjPt3y2vwGlaoLnv5Y/eQrN
         xcxTicIkym3q4raq2iInTFEoV/GN08wHaHSVuB9crFe9G1vkXlNpaxYitG5dWN503JNu
         9RIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900990; x=1797505790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=Vw2ik4E8V+FzzSwUahUzFyJZJhty1sIIfJRL/eOSOF7IC5HjsPLe7iSROozQfzjF+Z
         iM8hdlytflIeIL88ReM76OJYFAeet5AIAX78YMsVYRpNGWoYEDQJ/uzzYCOmZVWD9uHD
         bOnmTCZOc0IWFNuUyEz0zcesLCogb4rR1ef/K/9jkGKDSoCZKERxtNSlsOPoufyaW1cc
         3wRO5AteZJ1ZhFG62ibx8XzI6AwVLimOqlVj4rz4m9mC4XJofwF/F1fJHGmzI1LXQ4DY
         LbJx0QaAm9oyIOTFivHM8UB00xJdAVrsq0aAOvtkAI8/BFAkRgqbYZ3IrnLvh/HuB6QG
         ijdw==
X-Forwarded-Encrypted: i=1; AL+hErG8YrRBVIarfAv6wy/4Jq60r9fbxslzrAlZCq26xHxNk2ndvubhfWwrqnrOCXv1elSRiJFLy2BF+ICsqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEG7qUeqQL/++MWfYibtQmKUI/j3eBbTjIE6fYNaQdb7KGy5NC6
	8alqRxOY30eJqIIJqnAW7kmKVGp1lr8DDkpejeKPp0fk3D6xM8YUBtmnaFFjI/qJeLjGKgdIbnl
	U/MHEJ1DNVVVm4Vavu+PG3LNYYMZelRE=
X-Gm-Gg: AZFdTZdNeQVgTqTlvHqZZWT53BsGwj3jxkgBBFpfmPeVyrOJbousgtsAjMdqXTBZia5
	4E0Ra6LixxADvp7P15pg548qSJJKg9iqX1cJSchCMq+C1QHzSgCFyEEMWAS8eNw3/1vJuqNkRS5
	VA8EQj1uTKLz8vfrCemt/+R5uMumfPMgDGSH3jaL3P+Mn9l0XTBYilp6QqTyJvrVjl08dSzkWdK
	+r7bfJ9pBreVf16EUEk+sBSMddAqN7GGri2m4r2uGnmjnxvVgN4AkYadGhVHZMrcZD9S3NrlCsI
	oV1wlH8IqmN4BE+orTdRUvmIO339lEskwa7dQfPOQ+f/DVL5WkcMttNoYBFGjHGhK1BSX3Pfix4
	VGLlqFWjKEJIDDYjgXX/FRdrTeKcaqtCmUn2v
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr346389866b.26.1796900990001; Thu, 10 Dec 2026
 03:09:50 -0800 (PST)
Received: from 801862187583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 06:09:48 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:09:48 -0500
X-Gm-Features: Aa3M54q2rmIw3JYdNBL2lL1COlzivEQlRm5--a2_z6WtZuv760TsyY-3upWUdd8
Message-ID: <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Joshua Crofts <crofts@kernel.org> writes:

> Hello German, thanks for bisecting,
>
> Any chance you could send the PipeWire messages from dmesg during boot?

Hi, there are no pipewire/wireplumber messages in dmesg.
According to the clanker:

 The ~9.7-second delay reproduced cleanly on restart (07:29:39.398 =E2=86=
=92
07:29:49.155). Rather than a single 10-second hang, every ALSA PCM
open (spa.alsa: pa_alsa_open_by_device_string and spa_alsa_open) is
taking ~205=E2=80=93220 ms each:

 - WirePlumber probes ~40+ ALSA device strings (surround21:0,
surround40:0, surround41:0, surround50:0, surround51:0, surround71:0,
front:0, iec958:0, a52:0, hw:0,0, hw:0,1, hw:0,2, etc.), each taking
~210 ms (~9.5s total).
 - PipeWire also hits the same ~210 ms delay on each spa_alsa_open
call (front:0 playback/capture).

This is extracted from the wireplumber logs:
Dec 10 07:29:42.930873 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5180:pa_alsa_profile_set_probe]: Looking at profile
output:analog-stereo
Dec 10 07:29:42.930894 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5189:pa_alsa_profile_set_probe]: Checking for playback
on Analog Stereo (analog-stereo)
Dec 10 07:29:42.930910 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:714:pa_alsa_open_by_device_string]: Trying front:0 with
SND_PCM_NO_AUTO_FORMAT ...
Dec 10 07:29:43.146097 KRONOS wireplumber[3615]: I spa.alsa
[alsa-util.c:724:pa_alsa_open_by_device_string]: ALSA device open
'front:0' playback: 0x55b99fa6a510
Dec 10 07:29:43.146295 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:327:pa_alsa_set_hw_params]: Maximum hw buffer size is
21845 ms
Dec 10 07:29:43.158642 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:341:pa_alsa_set_hw_params]: Set buffer size first (to
4800 samples), period size second (to 1200 samples).
Dec 10 07:29:43.158684 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5237:pa_alsa_profile_set_probe]: Profile
output:analog-stereo supported.


--=20
German Pacenza
