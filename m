Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050097;
	b=zdbROLkYtEp7jaqR5i/6Hij7E2Wo3bIyg1AfuQxqrWWrTyDEDWf1+MtCJJ5ycBoNkkh0
	 c43UyqftiaaJ1ntdrdnXTG19h8cG8JhThRFZ4o1AygvKfVW7sdtQ2TRc86iFLil2n6jo7
	 q3NmYrZOxlLrbwVFeMq768KEcMC8rqxA+xhAb9MjQIBWBtaeqIgTqPYlY2fhgESqykAzN
	 RZ6y4TA+rxKTmAPKcBwAWVyPWXreXW+SWtSc+E57MOo+aE7h2HCEXOcPUbfewFfVMoEa4
	 P4+1aeGhZu+9+V4cUFxXuCehO3JMaa4fi1QiXx5Gm/LcsnW3Vcj3hkrTPNMywD6nyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
	b=ji3LT0A0nwgE2fugR6qLxGKBmtjqpDLkexm4bHlBMh2A1l/KqwgeiQ5l797XNdYI2GCk
	 gesa6iM7cMwzenxvxkg7PfRHmdhz0D/212BGNl1xDa2pcjEOKg2s5grWLdospzDz1sHR9
	 Gyh1m2MCNQ/zXTDHl44+0i0qtApLD4cDlB8EFcs/5kAM2dMeFY1SmFZc0InXCzGGvKBjn
	 GfOadkd1XZu1qs4I/RTeFqeBfhyeV2phgg6Nm9KNzzeTKN3tHhJfrZOLw/8MuC/aAzz9g
	 +BLPGDHJBKstgB8hIk60xD36NTANtPswCsD9jJ8oo7N4kBRpWV6xq2v+TypUrLJktCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNlpcX8c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA3460A2619
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA3460A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aD2sv2Ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNlpcX8c
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD86WR1841609
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=; b=aD2sv2Ga4qym0sn0
	pnUMEGHlmGZuvasEgTIGPIFbXmq84bNyjVf2bamglAwMIpp4pf2rw8NuYrGaAIQU
	6LSKvRgVchNYnGOA1LItHjNrBUON3KbGajo7uOyg+n96ipSKI0CJPqrFX0JIqyRL
	RYueAIl8jPZsGzpJe0n0yLojzSHsQMmh4fGNLWnjgAiI1O1igCtz9y0m5bF/s1z4
	BHwXjVVqvqA97OsblOKiEU4ttF7zYDstJLThuekfgheybizzSlUGJ7Gteb7Ceusd
	Dlj/9AWFdPvEnGXCsf0eYuSl7LH+sqPkwyVyOm9n/oReU45n05AO8FB01dXRFhKi
	L58OKg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972ds3r6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:15 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b51464f007so127179987b3.0
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050095; x=1796654895; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=HNlpcX8cdhk0+xNgFzFSFTkZS2/TQ5F36en+2wh5ohj8tJfCik3E+0jkjF9dQvGJW7
         R+9IG9dqe5dSzLPi+32hvh0EGMA77Y/tjMrRRi2iQY+PBjCVXxvxf2rXbyKCGGfvmc6z
         HW44fQ3/jplzPO8cz/QHnCLIDPi5jQ5FzHY5J2L3Q06GZhtiHWVfMDEtyxhp1DnQMQq6
         fGlzcxInCmU8k8AA7ozvPfGfOr/TUOhqFBJkSzlSTuFHa6hhiGeiCklSIN9745LqJOlC
         AEVquqhJqf+PhHGxPxW08cHTqDkp+Yy+oQke9xkZGtmuliFka3Zl/QWg4LNXigL2Hm+j
         K8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050095; x=1796654895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCACd/OnxUAmSxwTT9PSa+fSlnUAIqbQT4pmivwvUjg=;
        b=Y9eLtNw4UUj3kuYlC2/QsE29NC5T7VVDdSu+2ADLGKZ+d8ZscwvYgVLp9MD/o7A9x2
         PWtOoLGdt6rei7SCa1ffvG/PrNo9fzFeb3yqGYTdTSDKKqXpRegsHyQTAmOe61QqW4bU
         qCVkj6pcA7ryjVPTJWsv0fJjo8cmV9KHy3fdg+JG8NA3lUPLD1bBcmDQAdT+K6aV1P2T
         FhvG6K0zKX5DP1yCC1WoaV71TPuE/sDpBudeR6CpGciBQ7EXDPd3gLmfIHDOXUzpVcuu
         gQMnjMDFD+kVJ5W+m4G36W+/cmKHyHBXHfTylCLklv1ScFwGrulmakX58SbOEcCeCkw9
         d4iA==
X-Forwarded-Encrypted: i=1; AL+hErEm2/+vwM7kbnZXexHC3w06/oNn1y2qq5j8skdGxMUwsZggpBoCKxoCoTH1Bh+/n3h4HfHeCRqgl8/pGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+pqLowZOwAo7xCsikbXfKWZce2oAGl+bXruRUuXzE61CeQC4he
	zzmuL3d41rKI71ImlbA6pdkzb/mgJLdX91Y4QilFo07WYOwJD/2fBgGUOzu31gghFQILK0PCQt0
	BeAQKJ12HrP2rtG4oufR4WdndSIkFEOvrZMfhsLGcVDmfhHAwLdRhENs2DSpAGa0whQ==
X-Gm-Gg: AZFdTZeqWok3tjGEN+pcj+Uaj9eNpYIwKPCMuHZnA+BP54SrZZhZ2HRxz/kcOtD3TU/
	orQwt29LSbaqBjBS4Za2W1CC6j7J+Gv3Yn54M9ZzhN9D0l0h2nM5lcCS3Bc5ydoIZkPCIrE/jWC
	lRZUl2nF7XXeXh3yH/flCOlxk3bgNuz50wg9OtfB7uHI0WtlAN7HmguMxY4ZFFVgGe/0FqvkGZT
	uTQQMR7s3ekSYvaCU45d/BXKY7N6w2Ssfl5JCc0CsRLYTeEtb1XQ+UhCTR3LCpaDY2hKdMvLRD4
	5h/j/ehwWiRkTfsBKdfJE8R9+YJlVbfIVPqxPD509SjbCZ9X67DWnIne5yK7hLAoq1n6hRaIIlv
	F6YTKjB0Z26EN50SUeh31IfZZAJ4lUI+MiiqOIq3zcrdaUfBM/kEg47zurVQLCCtrtSaN2zjPtd
	VkWupsmjrPY+zavM0chRmrWBt3tpWLzYH8wbjl0966BHXgIGMwkX5UQ0ABP0VgMAI=
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225427b3.32.1796050094685;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
X-Received: by 2002:a05:690c:442:b0:8b3:47ec:b206 with SMTP id 00721157ae682-8b520475ec7mr114225167b3.32.1796050094102;
        Mon, 30 Nov 2026 06:48:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:57 +0100
Subject: [PATCH v5 08/10] of: property: implement the count_references()
 fwnode operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-8-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1493;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QGBZOXATPzvogQv8bRz5+cU8OtQXrKU5O2GztNywlBY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybC7QPgCL4ypZjcru2Zp1HicWYAymxhQVlo
 ryMdO3Zc+CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w+GvEACmqBibZJ4wWzbGz4YmShn6SyD7sGuC7vXXA3w9rAxmmp4ljgRQFzOLF/405YRmhGhNg2U
 P1GImMeUZBaG4ZjHHR+IQhrRNQhtVuKKTuOEeUpvRPGUsChs641MXXhaTuwAIAgL5uKZPln266C
 WdI6djmlaHsrQCjtgLCClhmTCu3ZYm82GORKZ1i4YCdlOFlTNdbCMM2nVy7ZSlGbBZz1OBAi8gC
 coVjIQ3F0sG0f/CMVWstB5oxbRdCQGFCIWdzxKhcHxucAuuV6Eit9DCRtUZzNm/oOHSq1wnYc2M
 BiA17tlOfnYAUCkFCM5mBr2FhoPKVo5gsyKDTNfD+9bFl/6hAthnTHF6fUtv3LDyrLWyWNITfgi
 fNAvYqK03+DDvw+WJlNPkW23d/LSp/kYpENIHeFAPDsaI6FOzK8sJLOcAB1epyqFxdb2iiJswB5
 SJWXQps9GDlFAGUXPXKWcCqEc4eniWjXexUYRoLOAZnORvdT5k13cmQaxIMbnUWX2nDXair7XKr
 OXP3QvdcJc4hvtdhApHKy4W/+2w+3TCVO4wX4HrvyidABV8KyiG1NBFCFYxi/7jy4lUTKjXp8+z
 UM4yARaEKpWM2AF7U2y+uxbOPwPfwkvQhtepNaXdBAAX0NsrbGg0GpsTdXx39zzE3Mk8+Br/JSQ
 lSoaP9z1X8a6aEw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: OUuDZiLy_WCHP4lD7wk21V91yj0R7aSq
X-Proofpoint-GUID: OUuDZiLy_WCHP4lD7wk21V91yj0R7aSq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX81sIQT73NHTG
 7upMBKnBTpCmoU9t6wN5PxFUjmTSPQmOpp9wqvxn0ax1y/agYpvKzRqmyPNWAXr0Bo8hA0hUcpP
 EiykNCbZsy5FyQvq/Cs/ke79OdGXmId60GJ+7D8BB2OKtY82gu+hNOW/aVD0gnfgFpovm9TPzVC
 DsUaiEzETdtbufWeQFvZ5VQLPJjgj3eskJj2/r8DyRHRAwf+m+uCjFM2Z7abcgsTX9RikCHrduw
 JtgWAdi8nX6TYxPXJAP28G/3F8uVxIV5bpUOWTvJmVFaFO0+YdM8AHf9OAJPAGuwlGdHEJeH4jM
 Z6QJ5FLtYfAOGI/OFwW4Jf2woBS5+NCigAo2W1/t62cFDpQ0waTCNfcZAV2je9Y+bk56la/wnmU
 FplL3/BD35hVRJSlBj6xhYatb2YmgKV+ENI3Ct4tbz5jxwKOHj3Xp59c1Fot6tiCaomavJWw4hY
 xa4bFbEGcAxo5Wu5ADQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX86BMhaCgH+Ht
 m888MFfl/975XnLsRB5Ak5Of5Eh37LqaK7lCAlaExtKaJHE1/YIhZUSLKbvjASYpR2FrYinyOEQ
 9UNcBmQ+ab0QpU24fBiz4qtKAmwggwE=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d8caf cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zSBz9IY8uK3Zdpgw7pcA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

Implement the property_count_references() fwnode operation for OF nodes
by wrapping the existing of_count_phandle_with_args().

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/of/property.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index f8f78b26a4fff30be9a76537161b7ca3792b37c8..2ac978fa92d19c6768c6cfc846122af4d80b685a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1236,6 +1236,12 @@ of_fwnode_get_reference_args(const struct fwnode_handle *fwnode,
 	return 0;
 }
 
+static int of_fwnode_count_references(const struct fwnode_handle *fwnode,
+				      const char *prop, const char *nargs_prop)
+{
+	return of_count_phandle_with_args(to_of_node(fwnode), prop, nargs_prop);
+}
+
 static struct fwnode_handle *
 of_fwnode_graph_get_next_endpoint(const struct fwnode_handle *fwnode,
 				  struct fwnode_handle *prev)
@@ -1777,6 +1783,7 @@ const struct fwnode_operations of_fwnode_ops = {
 	.get_parent = of_fwnode_get_parent,
 	.get_next_child_node = of_fwnode_get_next_child_node,
 	.get_named_child_node = of_fwnode_get_named_child_node,
+	.count_references = of_fwnode_count_references,
 	.get_reference_args = of_fwnode_get_reference_args,
 	.graph_get_next_endpoint = of_fwnode_graph_get_next_endpoint,
 	.graph_get_remote_endpoint = of_fwnode_graph_get_remote_endpoint,

-- 
2.47.3

