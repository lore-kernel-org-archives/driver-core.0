Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815188;
	b=f0McgpPDIzOgMNsWuMv6z+xPD2ghJN6hlFDEDYYRapl6/T606j2ya7yX+m21I+KTS2sW
	 JgHtCk9PRhtbOWa6DY4eMer+lT5lmPhMaxCzRqyCPEnxxgK/80KMjgQxFj0GRGkqlUOtI
	 S8x0p6HYq9BCziVDAK5KlB87lFXEpoNGd1um8oG+6ng7jBaYdR1JDAV/tKnitKe7lHan6
	 fD5TxK3on37u+bRDL0wLfUnyOKVjwQa6kUDnCniy+Nqx5TVAj9o2AVURef9CZa5CF4XKT
	 AKTjW0bG8laOb99YOltHBXe6CtHtf72D7CA7jfoXJQCAt+bFMycMqZVYJVm5t7r6ozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=pnIvinSzIOffXZcDUL6QnDnWAUY4yfM4dCALOfGpZOpY7vfsqRFdqUxBPGPKeXgNp4+Z
	 yDoHbfhHBGbn0ewYrtfjfc3QZn4E7/QqxepsKYOdxq/pp1P1REPU0VNizu4hwmSabLKhN
	 CsX1FQm7t4QID0cCg0z5Nhmy1legfcE3Dxwd5MWH/5xY2CU2RSExG0qhBvPP9OFv10aIf
	 bY3QfEXROl1vPKdbj+NdAvknchgpI5+0szWgb5eBUS7QYzgckUFEmB4OC3kE3fFe2xtTS
	 KGfWqGfgndSNNDfL7oYWb8GKS/F7jXtWWssc6cYr65L126khqY1k6rGLVlTO1dxozfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8DoE7RM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC2606A31D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8DoE7RM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEh9i1062886
	for <driver-core@lists.linux.dev>; Wed, 9 Dec 2026 11:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqr0hv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so532731241.1
        for <driver-core@lists.linux.dev>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=B8DoE7RMZpVXBih/3LsZPMEZsADUUsz8i2MDXjT4kgT34GfRBxJwQlOSOzpWJrqIA+
         y33a/GwsArB7tk4TbLtYTQWJobejaT9czipRmYddOU7MSlM/rdonltdahbWdU25HRLhH
         HPcBMt9ZgcTTMnPcqqBr3R5ZzYbBxtebPfH+nbJnkpXAKP3fszzwsauAVVN7V9YZBtHd
         tMv0DcT3FpEDJZBScJvlFhMwsMQs9HLh3DX6iD4g7UrJZU7O336PEF+KKXjMf3OKpQDt
         mdbczZHvnfPt32mo1KZ3HNTljygGZE5tDASklIu4U7PlwQGkSQznFTLiFFpKp/CveXWR
         ZPrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=jZyXAoTEHmilxEnK3Tm+f0Ct7Y8iBKfOlJNKDY/Dgi/BepR6QB/ks5Qp5MOeB9pFk1
         OARHYI7y5Y18GLaDlVedAzvjLQp3ro4ik3PpGFdqKAIXihioLZ2CjzOkGa9nAxDfZytw
         q129yUCSGOEijqGHg89IxyD7Tu4ctEp1kbziWzFxZ1x9lwO1Av1IkP7z4+inN6Qby5V/
         OpGzv+44WHoNCUXe3A7QtZ52Va4NFQsVn9qClcM8UJq4/LfLvgalER3hE1sjaAcEKLfc
         0Yl4vzO3R/0rKLzWWm7+wYOTYaO1wm/BtpxuRqCPnlviA4XaJyBm2eXhOcxuZF/cH3t1
         fr8Q==
X-Forwarded-Encrypted: i=1; AL+hErF6WijZ1B/oy0kxVrIpryIPourN0AWp+OkoXebDoNBiMgvtDRsuRcq9NAoMRZfHBjZAnyw0QWIiXSkXWw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGhaqdnKPeBJnLmNgxwrQ+WgUitk5pfl0ABYhni9RPZypRKwudM
	/EimLKyCTjlC6OH2vKglQZ6Aioime6eKpWz0KDA5SaW4m8u53tHYalO0+Sl3xhFeEXgj3HbMBYt
	WkQmW8KS8nNZzboG6APqkOdDhiMeZF1NF/3pkEyWyKU+Hf/OJiqnOomkt/LQSWJgnRw==
X-Gm-Gg: AZFdTZdwBFhMF1x6C+hjXdvc+7WMxfOgyJWf37CVfqfBb0JoDO7O7g+Zad4KlA1wBPr
	rvorfGZfF4MSA+BVfZI2RHWrAfPQEDxc+9dxBOr5I2Kld5/1moyVT/l8G4l2FFXRY9yzH5U9xb6
	I4aGoznk9C9alyGz9cb+AkOyut/afgqAtfMLD6uYitSJqXGIEcAvdBuwVjFXVW7gJa0NxGu61BG
	ov/JMqS306GBD9XI4Dr8med0UHRNg1E5n30d4afya7QNFcHFgyMJ4OdFSR/px3Ed7DJrnKCrrK+
	o3H8bM0INBGlJCxx1smQHDAGpyZVkQmZ0tutBNtZpUuhIoou0kWW7fVI0PE7pPZZnoUhsCiCEwj
	9ngz4CFx0t689/HgrHScugbwaRpIzFA4t0KvwOo6rvqifKXt53/UA22ClF0ZzX99PeQOi3DjtwO
	d5KI6e191GVRMMUL/QalRMFL8JSGQ8W7GHI77xllpRh1O5qM45TVZWBOAijwQPGQ==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003169137.0.1796815186641;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXycw6h//Z/ADy
 CCnD2hqMsfcXOfWruXFclbJ+xSOa9BzSTSL3ndklOU+t6uiaaOi0cLclopjNSUbbwcEMcLrGQo0
 IPy4Q+JSRiV3pdZkwz8YstRLRio08uw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX8ZMtkePmpY1+
 W+i+WxB7Mp0eCsVwfyYMlFVSsT3fW1nVmmi5rFsbM3o5+qIuCiM67IS7k5CEmgQwtipIRH/C74D
 8SPvitF0NXAOucyVrViOGl+jNJ+wXKZ109syj4rkRANEr2VxlAJZCBuJ/Esy392lHscWLehkgdM
 PVdmT6FJrq//AOjETeAYTqT6AkX7lniw81TkDaTidZqKODI/yMi9oMEnuGs/za2XpTGMl3CHV0e
 WHvF+8akSB1CY39qkQ5FNdqOaAnAAa7g9lDr6fJZlq5dkATLwxXR7mZuLtl4+rM8whtMEElw+2q
 UPZT9i2O5R83zdaqHtd0VfoDEpmYuRQPYsEWZTQFe5nqafehfn6vFxUmA4EByOoNzB/tHN4wZx7
 Z1y8cGWZsZ+uWWI/agiHXgavju3ooE9smyuFKT6KckXflq6ihoD26JTZEar5weUjgMswCBiDZdf
 e0dwUZkjr4KQPJAj4Cw==
X-Proofpoint-ORIG-GUID: BfA24ThZ40jOdgFCqSjnqde0P7IXuocI
X-Proofpoint-GUID: BfA24ThZ40jOdgFCqSjnqde0P7IXuocI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
