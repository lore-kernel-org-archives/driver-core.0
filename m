Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050100;
	b=otfZ3a71Q3bntGoE3r6rixbBhMe5Dn7/hlJYo6xpAZU++MvIq6M3F0T2kdmJ5ucn/XrH
	 JMOw7AB6Lnva2X9fn/BJarpuZm0jMxuvoDvMn8xiyFZR4mMpeb7ISLJbkylTNNvUIlk7e
	 7EyxmNzKvURVJO2GRvS41+HoKBc0eNVJmfrndYbFWcSNwrMzBXoFB3B9/XZEWXiyviWuM
	 1ApNwPUV8ItxC9ZD2P9UcdWfEtrNH1yCD6uyFYQoS92yPd5O8X/K5donhV3lk8QH6efqR
	 h5u/RTZPQQCcKLupd7qCASWAxV4vMqL3bol7aR+lPEjhuNGdceLaUgrX4Ojxwq2/2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=UMAfgv/bJboXJayM1tZMANNyGDWayHub3XkTymQV+yaVZzJ3M53MEmRfXE6nQUz+FTgU
	 s8oUuxciskswWKew+zQTUKQhehJhBM3hqep61IV1KpZfIRQOEGABUhdrRTB5eH5MiTTBZ
	 4O7oaweYHrkt6lWLhVfFhnsWlc5wo7Pf8gj9P2JRePe36bnOAqm/ZW9du2llQ05ai/kAm
	 BqlqILQizbmGeRHuCVmV7SYnjRm9unY14imYYFGHGsVtfvOb1LYwBRUYvjjg8ZZ1ZPy31
	 6/1tidMpMj8dbYObnELgAM/vLTr8OLnrSol6twhnJflUGcnxwvStD/jILkYkDuCMDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XkFKhfkA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11685606A69D
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11685606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XkFKhfkA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Ks12764095
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsh1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b35b88aa94so131940107b3.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050098; x=1796654898; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=XkFKhfkAtLJPIqbgiafr6+CpTVZPJve03ZiNjzqzG7kMpApkIaSMmkf3oPBjD8iLkl
         pgPRy3w4w/FCaaads7o5Wwq1bs8cPr3rm6D80U2yaqyCyydYu7JvCaPNY7ur4E1HBeGw
         iGdN+iKXbB4WPt5qq1g15+oZimUfXsXEHV3gZczIBCOVJaJd9Pm04vziJVtzpXig5GD3
         sJkmxdiOUsr+NfRQEXeeqVV3w1aASgIqSJTPGcSIg+2vw1E3sdDzCvUaWQ0pxkOVpbE5
         wDPaKb/qAX+W5QOqaVw2leVGU7ZHbmB4hlN7wcWdbFYTIa9g3i6kmuFV/EcZqD2rRNKY
         WEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050098; x=1796654898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=r9lwfj8eEnuKi6u3vk6tj6OSQv3HHLgL9hm4TC92olawUrZjGk4w+iIrdxCC83cDga
         gKXM5nQ8k5cfAW/V2/QcO+WoohoLTxnG3JmyYAj27GSJOOgMdDYQp154H/Av3A+NInW2
         AeUlGo0uS3ZCucK13f7u5CCZ5WTYgzwdgRrc9f4i493ZkiZUg1zLjE4RgrrBeBZli1se
         7cu23gWCj6YyglcSLcghqUTr1TGgfbIyMP4azRWddnpRuNgFZ6r6o0v9hhe8mo/4xyIl
         PClm+nTtuwPuWXsE87HNL9bYhH0rT3K8aOMXse1fEROW4TgK1ZnXp/PB+Rb1Ah3T/8NL
         3+lA==
X-Forwarded-Encrypted: i=1; AL+hErEJWZcM1Ntr0+vDU+s3zGWfTi5izyWnzTyMs5fDztyEsGJLqKQvGFB1Hl0JzxwzeUhy7qSXykQ1KkP5OA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/oU6AgBuk38gtV+lQXUmaAGLohuAjBLcmJEiLvITr/jHRuUFKU
	vRXFJdEZH/3EQ9rOVXIRO4+1AslB/Na4NstdTNRbH/rAHX+04HO+rRg1QCLXI7LioE04Zvzi97H
	9645LhUJsLXZbqpI2ctarjkYTna4ZCy53qB0uX7LvuG2pHxy3vcEc0ZKEIgUoUs3Xmw==
X-Gm-Gg: AZFdTZd0XSxD2d5tCDIkjvaqQKRssPI/cTHNxgPpvxaRDKDvbjZsMtUKpY3MoYxUv/V
	0kWxYcbxckMMWx7cQh1IKJne6miqSkdpV6fQJwmTbMW4fIzhyDHh7eoo3taLFNUc7P38182fHRC
	YYBYQlzYKIJKqk+UXhdl6knXvYeFk+AbtRnAmJkKl0bmxqUJiks8jJN3Q8xw+yqhGfcpUl7ykHf
	Sfp4rVh++4PuW75vD8u6l7ON2Ru8fILPNpd57GZDigHzsxVwM8TjUu+vv4eeV7FUgWxuK5pUWAe
	emi63G2N0hLcBDPxkc2qj/SR+S7Ew3uwIcQHpwR2XduWoh28XbAWYzMTxFlksFrRbMJAMyOvHbz
	HiYp1vEGIp8Dg841zGB+ZOuuMHujv/4GWD3+/vdFuk97Hr9fmzTWSFSzlsFr3MfKXvc1qZILkwY
	MQXk01Zeabxjpun5vnDw+UEhB6iJRY++Lf+t2pLURIvBtXgI2dLr2rz4n3z1vfa2M=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402357b3.21.1796050098359;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: QHTSP76DdftLWX5kWST2x_RSxtOiNhuB
X-Proofpoint-ORIG-GUID: QHTSP76DdftLWX5kWST2x_RSxtOiNhuB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX7y2geNeH6Vs4
 m973+MqKsmqLlQFS63AtLzd+N0GaLMUMxmx9GQcZtWUY9LyWCRYO/FsQ8XgPGTKf9xMDfX84jqJ
 AXRGlDAfcPIFEq4fP94XyOUbrvCbcEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX9Jr5Lijk01ny
 eW08dz1+Drf4BiKo8eDLO6iBJCvvVGQcKDChj5oOOHX92vKw/+5lEh4e5a3vrQsSyKotxQZTKjl
 JIkbNcvCSqoL7xMRsBuRyAoWozz4E/cVPVRZLC/ws8Dafl98MZRRGwaJvQZgFoaMyWXKllrU5BN
 JY2At0utsF7G/OAMgNNo3nxgjNDq9TAaX9irn7nj75hyipKdE4hlF1a6MR6swvPt+mTzqjvOxgb
 KgyFNd99FW2K1JdHoODSuG0uthUQ0DeQW0iYakjd1ARLhahoqZSDYPyOdNp5+UDG7/ElPAxMlFB
 mpcRoNQpzfCrC7bVOGdYJeRCfBWg7XwI4Ajs619fGnzReeZlfsdH40hf7xjBLfL6JLZSxhdI6ZZ
 hxL811e5ccpFYmjGZTVDrryOIBVaW0gumA5oqRKo1WdFYcRNebugTfGweCNL9OX1r5BzqWwu/0j
 bx8ugB72Ky45jfiIFmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

