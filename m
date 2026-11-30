Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050081;
	b=o2pNyGzCN1S4VfdF8G9POPdFU0KM+W8RnRayQ7pO0LY+bsLI58p/EHUjoQgckzfLoVJs
	 6/QaUmXxwxhHoad+ljwptbXKu7kSfFz0TZBPRmAe4npt2lWAbhm+T6WXtYRTO0i2ER/y8
	 u1czXnfb1hPKX1d6Bqz6L9n+WKWRHduVcYvAfCYltFTgoTvHDdqcbm62UWXVhoI9dtXFP
	 RVMUH08Nsq/9LEjMpV8F6cQR4hkwJHrh9PCZ/UeiJCWFquRs5+QclYztGjbOWFCtlpuif
	 paDXLTZsRLByJxf4qlzp/pfFy6kg3+zLNnVgEzOY3ww64jrluvIfNEtC5FZdweIYs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
	b=AJduB5nsMrpVNrGv27vnzK3NZlg/HHMKP3BIUAv/WCC9dGmqs9ozyrDPw/HCXMJvrZML
	 b8l8HCr/5rgAO6TXi7QG+oFKowWWFGM3mNmWv4YPiq2yKmQQtxKIcYrIuFCzajM3H2Rw/
	 pkdPvCxBIinvlneo0zR/zFhceKtZcQ2Zfec/payJ/Q+Ck5zCuwGggZjx9r4aTo87Dhv5l
	 8bUDKPsbrDtpVPJZtyQEP0R2yY8SmMTUO+aDqEKD3m7qd0z1EygQBu8bKXQP8MDU4wgFV
	 8QD4lXFTZ9dHyQn9i6xBIMoWw8YeVGQ8K4JfuwgF07nwxYwGwIK7VSu/EzNRgknZX0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Md2knM38;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428FE606A339
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428FE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T5Dw2Ihq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Md2knM38
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CAR1056835
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pSijwnVmUzmTayveq3sX41
	oR/hrbc9y9iPwQvNbCDmM=; b=T5Dw2Ihq49t7tftD2ppmE+IlkoGnVPOkzc+37k
	cTDmEktz3jgEJm/Z0+L5t+JYxVXmYRvHEGASVmqYd2lVL/S3nw7F0DgZ585ymw2q
	5jVHSy3ab61ICT/pSm9Wa1j1leHH6I0y1jLjTJSoTCmnEEKzTWXyDUqpx3LF+BAK
	RUrw1l5PO4wslF1s/B0c3aQRxwuB8Esc8SowTyQFDNqMRWuDaK2SN156X4r5WLpT
	fsv7akjua8ruGmHJ5rG+p8b+rz7k21u9Aiw/ikFe3rqYXfuR3TshUekgqGwGA8fz
	W58+r8z+zyB3HKO3sAW496GyInBSDnROBtM6rOJxl20rU/2w==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhs8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:00 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3030bd581so142652617b3.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050079; x=1796654879; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=Md2knM38mk+qUVwWSF8YL47VyhBqQACegJyKBx+WU1J1ibQeMeCO8rc3/eMZU7eLUQ
         izbQg9pscEi3JjlhGZsMmiZuz4tiHFWbyvH1VyQ5UpoRTdDaMyZiCU8EST6iZpk2p5Hx
         /BIh+8blwWMxXQFDE+BYpiYsiw5nXkrN2NGU3Vh+x1QRLO7ZFDhGcjR40TB7gGUOhumS
         n5PdAu5YByIXgPtojmpoXo0gc0+1aFjXiJfQmaJMpsHIgCNjGmGFev7BbmhH8v6sjolg
         xivGiKn+UCM4OUUmTfbgoBfwX3C51t2GbfIMsD23zM2p5gGNnNzsY4YvYXjaQf6U0Izr
         Ls5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050079; x=1796654879;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pSijwnVmUzmTayveq3sX41oR/hrbc9y9iPwQvNbCDmM=;
        b=m4iJsR/dZQHTVbBNgtmUkrIbeQl35kC2IfmkCsK0k/x5fduuGWeJAr4tcRlgoCtZYa
         9Y/xGbA4FoKN229jeyIZq4g0NivDb8a27zP6y1lE6MfikEsMrmEYILNzjP/0OwdVi3u5
         shJK98VEFiCnal4e4wGfVpnpsAVfRePrpkRbvsEQayTfdx5syKu4EURfQOfbr8vNuiVe
         vRTzEdmCuf6zps2tH0Uu63neAQ3UPsbu8g51KRHuY/xPMyVunqxuvoqkX1lhE/Y8FDwC
         a1FNkgy47zTjUzWaufwUMH7BeRAMdY3Q9HU/MyzhxnZD6VjXotM4K/BunrKR/aUtOyxw
         fT2w==
X-Forwarded-Encrypted: i=1; AL+hErGRCINIuOGu8ikpwt0ZxXzSqLB28Tr3W7WJqjxR5ZXeYKjmwDTUEMkPoFz1GVg8+4Vk500o5vubHEc9+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9olQvdfQwRIXBP9rrbhGfwG5KLu9e7KjQ9ZmcqxZbVUdtya1yx
	N9r5LNrn0QWL9C7GQvoVfrz/+s3T4PpwrfvjI1L7oUBk6IF0Z5YCBfXz9XP1ITwZ4I38Vte37of
	VWd6d/N4uwVFou7oy+a9iUhOLKJgu/B1ldtnOJP2f2ZUu3KhAjEK6HIuYwO822BbwmA==
X-Gm-Gg: AZFdTZf+onWF3wNMlLIa6y7yWP1jkLBuvZvlECZ6pAVanxPa6V06DEjIwys3X3zg3GI
	PjJYXcNV8gSBv+hgZZZNLu5iMdQ3J1tktx9m5JqMOBZWm5m/AaVq22JBO4qOLJYy+3mkdWgilgA
	7zdaUkFtY//UQFtMzUBgh6GD0OxXCmNOjfVb6bTKtuGGJRCjf/V98OTd3cMXB8E7FCMAYx52fdX
	sfYR49L2vSTFT8SAs7FT9118bhIj1hAIrkau4jiDwQfONKN1WV6UOFJqLBBC1JZP6PC0zEuZF8k
	2FhbMU2SyOjXoZbUksq/1ep9rmC2hfVlU8WToBmbNgb4WaZmpdsOyWVOUPLsvGptO7hsn+d2GsN
	a2V8h5/426BI5l5NJnrKrUVUmr6a2y/P4Be2yyyCXRkbtGcoi709NxQYLNv9YjiSzHvaRgb/lbD
	srGgUXa9QSrZljPfQRfeykqhI+o4mZygIpQPbPsVL+zE04zjdFp5Iv1QPEMoeU7GE=
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607387b3.35.1796050079199;
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
X-Received: by 2002:a05:690c:a08e:10b0:8b3:90db:a83c with SMTP id 00721157ae682-8b52043c59bmr93607147b3.35.1796050078527;
        Mon, 30 Nov 2026 06:47:58 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:57 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v5 00/10] gpio: make gpiolib-shared more fwnode-centric
Date: Mon, 30 Nov 2026 15:47:49 +0100
Message-Id: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJaMDWsC/3XRTW7DIBAF4KtYrIvFr7Gtqso9qi4IDAmqbRJwa
 Koody92usgi3iA9BN9Ib24oQfSQUF/dUITskw9TCfKtQuaopwNgb0tGjLCGdLTB7mcKFrALEYM
 2R3yK4YSt0o3rCCjOW1S+niI4f13Zz6+Sjz7NIf6uUzJdbleQUiJeg5lightgrQNqFDNiF1Kqz
 xc9mDCOdTnQ4mb2ZFG+YbFiCbCGcSuNk2TD4k8WIxsWL1ZLWuBEWKM4bFji2dooLYtiWbHnioB
 xVrIX1v1RZoTzpaxmfjSK9joBXh75ua8muM74f5Jayh8hJb0urq/eTcgQa6o62XSSSlof/Fzr4
 br7hjjBUId4+Chj7n+Wj9A6CQIAAA==
X-Change-ID: 20260916-fwnode-for-each-prop-d7a6f90e7338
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
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4714;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=r5H4GZsdygFa8TBs/fw7hSdX9vofIg5/sx0u5NT5HY8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyaYel+22ukmQaXGQnl0ygx9vjUNamCziGq4
 bi4BuI2AkOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w/B/D/9AI/AYeA6w5VLG7y3rM40gOc6c7kAS00dMzSULllPBcf49Y2pjZsVt8+GA0F2zmg+diu2
 Nw98xy+4eSy3YVPDHN5QhGdllpFGyjN5GDp0eXUaiuI+ElQxuNoU9z7HJ7/SjdqqLcuPykmgzRs
 qurwf8pLPDC0XeswcPQZ3O89H4Av8S1m+nq31yOC9xlNbHQh7X5xL0vjzGSHn2U3manxtRPSoQY
 k5H2aq2u/P+r15R7qeFAWU1SAriJf748t/IcjNMBY4ZDxUvUPsuaQtgCYzaqv8p33R9TeWBjXVh
 jfzr3OfDANChPiLzcAUQbav/MprxqRGXLPyDWC+NoNAbAxq51XOM/xcJKHLPozWy10P8gZSXATI
 Mg1nkE59V3VjFPfhEuCW/LDb4q6+vDbVH8R+x/YBRxqrBtxERiNlZYzeLblzf63NcSej/GoNNCY
 ce/QJdFJ0rRnBfSZ8IvJVikeDKS32+PUU1mhPInXL+Ml+E3G3PB58mELkw6zO6GykAQ+83wjD+g
 FY+VxhR/HStOdyxA75fPnYr7PTa8PWoSMUWYnOsCzFuiNa1UIxG17iExRKotAGMRKkxnmwjILfd
 sHyV06C458PSNvU6c9i6LwJfuQ9HTB+WmI7l8X1b/lzU6QKBlrfUG2aGDgPpu4RkgjCLke9otgx
 GWyhEOEsh5wKd0Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6MSWcfWjBghq
 YvnpjZ5GDjavshgNjFZ6qA5lPz12+oRxCGv0FblLgW6rDQbFcQQNh8hG0PUnyZ5HmfxK6JDOE55
 D+kll5Psv/pZUb6MDvYx7X5l9SNhfUvSPqK85n6casUA2ugsnD3EfwaS2BkMgfQHyGbXusQpNwh
 tXVmgpUVet4gu8dg/u60EBhRm2RYZTmZNdTj+VABYb8hDe5XZeSo6mEFl41tIY0wihGfeSdfxfL
 xtAtB23zGff/f5pb3OU8KYi8jUCZ+zKfTc91o+Rrs4pvjdSup3vJlDeSTXAVaQ+o6DxcCLgVPFr
 0uZQYUOt6graewDxuWhCXo9h6hC5Y76JLnv8Kw9FweC4dFtiqThjbQRu7eACUHsQn1K+d+RdqLC
 i0Mv7TzEulhQvb5VOx/8YmnjIwqfQZOc9DwftuHvhH4OzsTVh249CNKT7HHvL777ENqFPB5tP//
 bOuMB5QX0LFc/6PBh0g==
X-Proofpoint-ORIG-GUID: e_XTrWCTgXKg9gMWbArc1T2xOJwQk7C_
X-Proofpoint-GUID: e_XTrWCTgXKg9gMWbArc1T2xOJwQk7C_
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d8ca0 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=268TmXAmZi7PCZOmIe4A:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXyI2a8PtqO+E2
 4/O+C/tHXLfEubylm6eeC76SoSWVNc5B+1UibWYl98SzC+aKb3JklFgl0QINAYcm+9FRaPW5tOw
 BrBPDFyP7NGsvM7Gwv1chm0x/lPxLjI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Currently the code in gpiolib-shared.c only supports OF nodes and uses a
lot of OF-specific APIs. This series attempts to make the code more
generic, ahead of extending support for sharing GPIOs to other types of
firmware nodes, by defining two new fwnode operations, implementing them
for OF nodes and using them in GPIOLIB in order to limit the OF-specific
API usage to only a few places guarded by ifdefs.

The new fwnode APIs are:
a) property_get_names() - this closes the gap between OF nodes and
   fwnodes: OF nodes allow users to iterate over all properties while
   fwnodes don't advertise all properties in any way at the moment
b) count_references() - there's currently no way of counting references
   in an fwnode reliably: using fwnode_property_get_reference_args()
   does not work for empty references (e.g.: phandle = <0>, <&foo 1 2>;)

The first patch adds a CLASS() for string arrays. The following 6 define
and implement new fwnode operations. The final patch generalizes the code
in gpiolib-shared.c.

Merging strategy: patches 1-8 should go through the driver core tree and
be provided on an immutable branch to me so that I can pull it and queue
the final 2 patches via the GPIO tree.

This series depends on the series from Alejandro Colomar adding
strprefix() as indicated in the b4 tracking.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v5:
- Take the of_mutx in of_fwnode_property_get_names() to serialize
  against concurrent modifications of the property list
- Rebase on top of v8 of Alejandro's series
- Link to v4: https://patch.msgid.link/20261126-fwnode-for-each-prop-v4-0-d4b370ecfd52@oss.qualcomm.com

Changes in v4:
- Rebase on a smaller bugfix subset of Alejandro's series and go back to
  using strends() instead of the proposed strsuffix() which doesn't
  cause problems ATM
- Pick up more R-b tags
- Link to v3: https://patch.msgid.link/20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com

Changes in v3:
- Rebase on top of v6 of the strprefix() series
- Initialize variables managed with __free() at declaration (Sashiko)
- Unuglyfy the usage of IS_ENABLED(CONFIG_OF) (Andy)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261113-fwnode-for-each-prop-v2-0-4edc23d5cf50@oss.qualcomm.com

Changes in v2:
- Integrate the series from from Alejandro Colomar adding strprefix() into
  this series as a b4 dependency
- Reuse the existing struct strarray in the new CLASS() for string
  arrays
- Make sure that props != NULL in fwnode_property_get_names()
- Replace string.h with string_helpers.h instead of including both
- Tweak the kerneldocs (Andy)
- Use size_add() from overflow.h
- Mark gpio_shared_fwnode_traverse() as __maybe_unused for !CONFIG_OF
- Return early in the OF variant of fwnode_property_get_names() if no
  properties are defined
- Add commit removing unused leftover code
- Remove useless alias variables
- Link to v1: https://patch.msgid.link/20261104-fwnode-for-each-prop-v1-0-6e28fe1c72c4@oss.qualcomm.com

---
Bartosz Golaszewski (10):
      lib: string_helpers: export and rename struct strarray
      lib: string_helpers: implement a CLASS() for string arrays
      fwnode: define the property_get_names() operation
      device property: provide fwnode_property_get_names()
      of: property: implement the .property_get_names() fwnode operation
      fwnode: define the count_references() fwnode operation
      device property: provide fwnode_property_count_references()
      of: property: implement the count_references() fwnode operation
      gpio: shared: remove unused field from struct gpio_shared_entry
      gpio: shared: generalize most code to firmware nodes

 drivers/base/property.c        | 115 +++++++++++++++++++-
 drivers/gpio/gpiolib-shared.c  | 239 +++++++++++++++++++++--------------------
 drivers/of/property.c          |  44 +++++++-
 include/linux/fwnode.h         |  15 +++
 include/linux/property.h       |   4 +
 include/linux/string_helpers.h |  12 +++
 lib/string_helpers.c           |   9 +-
 7 files changed, 315 insertions(+), 123 deletions(-)
---
base-commit: 7922eb284658942bd2414df2536cadb2a1d7831d
change-id: 20260916-fwnode-for-each-prop-d7a6f90e7338
prerequisite-message-id: <cover.1795695151.git.alx@kernel.org>
prerequisite-patch-id: 82777ef50a2bc99b1e6f163a2dfcb795093d391f
prerequisite-patch-id: f2667cbc4cf347427b2dccb23e19aefff373b3de
prerequisite-patch-id: 62b224f17ce0f2e68e8963de1180d9764dd24fe1
prerequisite-patch-id: 49110713d1b10ae2972ae738da383215d9be001b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

