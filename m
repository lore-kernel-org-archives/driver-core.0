Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050093;
	b=eB0xIKMdSsCnskS/fk1Yw1T2Oxms6QSRDSH+/Rmg2tXTRCiyL67mWIGZucobeE+xVKVO
	 GG++Sp4pIZafcNV0AqxW09QP1od2JqaWTi+ibuX77fH5KYhXPnbQkJzHiE8m+ldv0H3Wm
	 i5KbnQBe5xZgxD7RaqdSLy1HyYP5NtCMjM0961DaINGqLpD8XJRxkz4Xi1istOMJJaVYU
	 Oc1EGsEzz/zvZh8Yl5OHd0DQD5SG8why6/xoXM4hlts/POYdWjPQ49WqcbOZas664cPyY
	 X9eUFwwR01MBryr82fXl37uRDRpbXaZQtIvtOWAaav8K1nGN1Z1NT4NiZYYC3magJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
	b=kof0E4Uk1dX/oAFRA7iSKtAicoMkevpsKfS04/wzb6thV4TIbx5mAYYE3fA/Hx1lDrJT
	 U2/FbaTnUt8PFANzJazGLtThhAYo7ebd+5BFlMS1/mDzBPyxVpmT7DzbWSEk+RDHKVfEU
	 NWn0kJw5sudRoxnsTBOy/QYxAaJcVnJ2FeJUbIFUr8Pqp0q/0R2aDfKVOYye08AbRUvRT
	 7s2ZaTmkh9bskbX4Vkv9u8GGjv3W2xROJ0PZhjO4/+w9d9RIwKwZxjMaSzoPKknau5sEU
	 4nnYl9VjjLogcWjIqglIBV2IKjpTC5Ds+yKOxugwgmCXkf9CcS1Un0Vph0UVYeO3AYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LBjvOAh/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XfTGw/jR";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B0606A696
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6B0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBjvOAh/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XfTGw/jR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Owf2205957
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=; b=LBjvOAh/dcOtPpnh
	1ACx31FzuqU4BRHuQBtnTTY5pvZDJq00B3Yt6ywjMOhS+pFVx/S+q4klLIy1B7S+
	ZCO3KsV0jJjgY/H79qFH19i9WO1KItFbqGew/tKUuJcILo65VezzPnFtEqAaYZy4
	QKj1z7LsEH1Up3LZRYtQq33/3nrLoRiGueV9ZDh9P33FT9f03Pxq8PbInJjrfrXn
	SmLxOPZza88hW/7q7IUgf9Ak9QCjiUB8oiWuqDwDmk5PLk1tXfyV84DTuLJrMvCO
	ZU2fen8BhyMbWd3h51ZOMzeCaM1AnehzqorVIlor4njR0LvABk2YRl2O6p8p2wfz
	ovLbxQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfsqpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:11 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4b2b422c5so94933797b3.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050090; x=1796654890; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=XfTGw/jRxVKETI9/sCNWQX/oZToEGilRfB5c7VcDtDbzuz1YCP7EbRIZgi0WpZitdA
         V0iQYw7Zh67gej8Pa/Ob8CFLwKQ2F1v9fkn6IMTROc7g39bJtjBU/GEgqz12GRvbzqvA
         j5h8Zu30/hJBsTSMrqervmVycmmJrmLJm/gtXHLb8+eh9g12eEtuB2jA70ynCNTnQf3E
         aPfLEk0ksyaQ4j0CPcXnJde73jqd9nDvRDVVvSvK0nFTTwkC1pXKtGoEV01TIbXhquWC
         NukhyMHVqPyPijiGiJ6BpIneDbNlEEUIA8h1RRANI1aCFCoBgqcaOvZZ4A/SHpeN20Oz
         37zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050090; x=1796654890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itd8Y+uchN2HJrYq4RSPlfZt/iDxc9zWsOFSO8a/jcY=;
        b=Rhm0TQyevm2IfcVdO/WZyagLhcLnLEtc/DpoI7kvDAdceRCY4MrvCEFG+hoQttE8VV
         Nq35sxJDtzSa+WpJeyFa1RVF/ruMbcytSorXpvoMeHGhr/UV/E+5+lm00X3C04Ol6NXE
         r5+gBCQrEEmHG4XdMmScoXqPz9BhNGssvd9dptXlJnJaaqWYPzvFlL03lBzqAN3Nx4Wl
         QUeiPfKyS0qIw5dr2ZujQ+y+bUHmpXveQeVhewowm7mu7N58m2Z7jjtJtVxHy6cL8ThO
         eFaeVxBq4TTtNYUmVwP+gMuijMcvbW8x4lG/CYjzFoSiWMv4SZXmoyQ0aYNCnRo39J6a
         hr4w==
X-Forwarded-Encrypted: i=1; AL+hErGyXZBo3dOZqModudh5h9KHPbmrirDdhzj/tgacHO4dgkzsv5J/7JxZlyj+UMhVyHePVct3ywpf/zh6lQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tGRYwsDv62RHicuL8+TpAK78ENtTIqrpSkpeRJjFe9J+0TVGH
	tVZqruXb35uxrZu0q+q3oCqrwnqy0O7Whtb1npwHFb3NepVQYZYxS0gDiDxuUGctftGgUzm1kiN
	or3NkQrBq888FqljfDkVoj4G7SjPx82UzE1G3CD5ogJ5ujac6zgI5T7QRO/uWtDZglg==
X-Gm-Gg: AZFdTZefw4HZ2UJRxpCN3R5GcnnqkRnUsrLecoaVi5sw29CULDRHCJ9KX/QSVPYtrwa
	fcNjbu/kOYnEspgplcdjKqhqz7EcP/nl3rlBSOhgDTXyqKri2ZFWq8nVlRzDZhpt6Etmiq5yCmX
	JUB3rGvs518nPj+eQYn9/5CxDGoizx9y0eHfQ2aQPlOB/lxwhs7PFGrv6/siEPWO0dpzf2trb2U
	Zr/7gULsOvK6xV2pWTabMBjaeq7EZjzvHI5+LAo6K5LQMAYrnTy591G0kxhd1t/+Lp3EfrVZtsn
	Bq08uG/dSD+/jtTwRVimooTrFEd1LoPC5aK5kgyJZC8ocXEZezNhWcdARvbl592F5bya1raViDt
	tPOPVYGTKpNB5nlROG3Yp7QRV19yMWE+M6+Eyd/Injk/IwUf0gdMQWHDwORVXO5IDpOO9DSZ73A
	AIYNe82XbFDtn9uMkBVI8yZa3RDmxxKK3Y22nDM4ubxusNErzmXrIOQycFv0J66PA=
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619767b3.84.1796050090366;
        Mon, 30 Nov 2026 06:48:10 -0800 (PST)
X-Received: by 2002:a05:690c:6986:b0:8b0:a30a:7f05 with SMTP id 00721157ae682-8b5204ef015mr128619547b3.84.1796050089899;
        Mon, 30 Nov 2026 06:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:55 +0100
Subject: [PATCH v5 06/10] fwnode: define the count_references() fwnode
 operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-6-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1638;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uLLErtVyyBCCkNg/MASZUF+mZGiOHH8LUrLC/RKjXs4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybO+jNymqH48z4XQYfUmMrJKVLriU9ZfZ9z
 6sC9UXVcWyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+v+D/9224gn5P42CAWURgLdRxFkMPxN+iRuD+QwfsxJpd9nQy0HNJm7lG2klzDV5Tc8xUCFNLR
 uJry/GCbsJ46IAv/c3Jnp3RvR4t+MhiC/wEo+jmUGTfhbSKH9KDtZWYcQjuqN3nJ/svhQ/W8YLZ
 4dv3j7HzENbC9gM9lVH+iSriIkRNBa/BmRUsXloGj7aNoB6VCJFGpUBOTlKsipmbd2emgE94+Io
 0SL6dXousODGJIeNmli7ClNiVke1N7/GO6EvQoVYGwhgr9klWa87uv1sA4Hj7QxfRV8MGVKEGuB
 4Qo/zzJL1yWN9NSrfAXfKlLHN5G5PcDlw71s1/YLpcjcVZt6IhYiu9MxpKyBjNCYa3qPkthPx/2
 RxSwHE4uMPcFfoqpZvxh5rM0mg4Zx4S4vD5xO7j+lhvP0a2yyMBic592hM9Skr8nESZW23PQd9S
 haZ2eldAnl+aYqNX4qDA5nwPhogqGxdsZDxipMJeU691EhovsxxvqPn+Sx+Euh+3D+qiBPIiEjS
 bsTWJ9VOwKFh0IcVJCMD9wVB++qONdNm2BHss10iA4HQVIUC7iPF4S47s/o++l9/iVzZCz1+Hgg
 NkhRg1BYptJVGotBKFb8lRp1TmP7JPFrN4my27C04t2R9WEKHXJUu7Mxz9MCylSQP9x+JATZFay
 +I7Et08DbtWtLJw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX0aU/9bOWPC2O
 kTt40sAsdOIbsqoha+J0nNnsOm7jlE4IjfKr2d7cQ0kP59N1PUkIo5oDhhVwU8bwkY717SPoADs
 rV0V1PUFxJ5LgMaNoRRVGeR46T0szzM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d8cab cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=pu8Hlg4PHyDR7New1bsA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: SyZnu5c8JmezMXWp9Ura_zBap65PvPJ1
X-Proofpoint-GUID: SyZnu5c8JmezMXWp9Ura_zBap65PvPJ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX2FxD/o8aEhRO
 zBMgViHwrcTFZGf1TY7SnU9OL9ILgHKEiW6GGDk+LRoV7d1ykEHtDfbNkMWQwr0LejNDQB5+oLD
 wv1FUkS4TG4Au7V99jwJcTS7AMwS1sv3YQ9rWHMfGCidRutncNBFB2uObeFJnakeVg9WHsNltMj
 60OxNA6pK1Sttw93PsuEI55j4pKO5HGZG714OCLcmpUwiFOOW6+RHItHipfZEoI+IJ6p5jtiB1h
 dARlto3z1JlzqR7QkNEOM6jxGmz4XehPTRR17IQ61SLUWHFGpNTfWCXXBfln56iQEmn465ZLPUo
 Bu832Qgh6uZpWjq/g/39NnxMZqE89dim980F9cE9ajyYsLiqG3QGhNyh2j7n8PJ4zwTMyQjVKDE
 kGCzm3EfvTVLhefLzqnR2n8Uu3RzWM1uaPpOn64Lzs5ipbiFCAq+IsNsKl7ikDQ4jSLQdLyO/Sb
 R9g4DiQlvxCh9QKPu8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Add a new fwnode callback allowing to count all references of given
firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index 2d7e0b9245d445d473c7317bd27058abe5750b40..15acade60564ddb5f5a48f2235b626466d77dbdf 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -137,6 +137,10 @@ struct fwnode_reference_args {
  * @get_parent: Return the parent of an fwnode.
  * @get_next_child_node: Return the next child node in an iteration.
  * @get_named_child_node: Return a child node with a given name.
+ * @count_references: Return the number of references in a property, including
+ *		      empty ones. @nargs_prop names the property in the
+ *		      referenced node holding the number of arguments, if NULL
+ *		      the references have no arguments.
  * @get_reference_args: Return a reference pointed to by a property, with args
  * @graph_get_next_endpoint: Return an endpoint node in an iteration.
  * @graph_get_remote_endpoint: Return the remote endpoint node of a local
@@ -180,6 +184,8 @@ struct fwnode_operations {
 	struct fwnode_handle *
 	(*get_named_child_node)(const struct fwnode_handle *fwnode,
 				const char *name);
+	int (*count_references)(const struct fwnode_handle *fwnode,
+				const char *prop, const char *nargs_prop);
 	int (*get_reference_args)(const struct fwnode_handle *fwnode,
 				  const char *prop, const char *nargs_prop,
 				  unsigned int nargs, unsigned int index,

-- 
2.47.3

