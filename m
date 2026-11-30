Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050089;
	b=zN+K5p3/m+QS/69H/PViA3xpsmqiSrAnooxddYfBPiAk6Vr5zsyjdQyRf4NwG1ngYU2n
	 RdaxTe3kA9LvgwFyL3FwBIMiO3mluaKrFaY7cQwSmDho6MYJaqJ8Cw6Hxahp1ak+0HQY8
	 dFQZvsfeJOjjR7T/9iCVBm7kGvGXx7NVGDhl3II2OZXhezRM3k9n+OykQ48tZzI2TWJiX
	 eTEJZFxazT17zlVqqyJGEzQNMIC148VUXj+z+yybYI1XM4+lce2VdcJrIRcpbSrFOGc/W
	 HqLgNB+9U6Vdi8GfAd/v/fWcXY+DmC1McYzGTsY8+hPvlQf+DRCVdXn6omBY5bYtu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
	b=KgRL8U6jb8POWT33wUVm9yiKTwah+ScAL0JEjsWt8Zlv4NUeEvoxmfVI/H1NN2YR3Ozd
	 R+KB47AgK0+CyhvOZTGOnSUnpBfFKCfQ9sqU/MTr3HkEPE47+XBNdrZdNXrR9oLGd5Oki
	 4bGrZMaK8QkzKuYbmJckuPDAhRuwpkIskb/qtyl5xecxBVQ6pi559vkHyzYHW+41O5lZk
	 ySwM421tiUFQYV3QE8D21pkxtWD1+05rSahU7wbmtkFwZzgutLLQyE2tnrg3PJdXsY5FM
	 5htSMZaakKiRUi+ST/JQXe/izBsoB04cumRLEJ8GzxzGuAi5ShdXbckQP6XK+tAygyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0ssO0oN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koAPHWXA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F17606A6B1
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F17606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0ssO0oN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=koAPHWXA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8I3o2764031
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=; b=M0ssO0oNMNG0wsuC
	s7ZpPqL7oZkBSl878Y5upLJwl6yIDiH2D272UxZSsg+IrE44uenFM/gjK+b6j2eG
	BNZzSYS1kSkApVSSyxpiHZ6VNVkmpLDFTbvX+cVBDttbUWZxyfid5lF7IWGEGcWk
	qIjbSpLIqPSpeC6GiuiS3cAHuSvhxI96jVraMZl9lzXXWrePlxRJ70WF6ykfks3b
	DDpueoq81R3N0Yrx4T+nLc+Cbh508MgRqo9s0PD27cfyL6+viSyiBCW2XZ3jTJDK
	XheGRVES5LVNNAeQP1VONi2sa2JD8KeKIIynlTSysqsv9cJnol/2JMydVV8wTXDv
	72eOOA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsh0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:07 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4d09fefd7so92399377b3.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050087; x=1796654887; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
        b=koAPHWXAuKQxIzUkYPc/IGOWgchYEvHs0aQ9vSMPWr9HGBHkGitKtEiH8Qlc/uuqN3
         r4ZDowbXCwhhhDTIa8K5CnRFVeeh4sLi+VZWKSJ6u0vGI9vDl37VY7TSM+WlHbqnZjOu
         PO2RHD5SLmHyU8P6BnQwLEj0tbZ1h3UftnnVqUfI+LYy8bIJyaF/jgn5yg0iEURwhTul
         U6gDKQ1QyUGeyHGpPZmVDezmpQoVXEqkcTbKwF9rCSuSBKWUBVSq3fi6XBQovdWM0LU2
         3bFe6KhiBYXXzic52jnJiOAci58sw4rBiR41UyqNw5E1cdf4mSd7fmW7UVnXlr1bx6kX
         w0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050087; x=1796654887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtXNYn5qOziu83a/vEmPVmEJco6kq7n25RZMNy1862s=;
        b=Pnfj6CHpYcwve2eXynxkN05ujFKQthRxXaWv+3IH7zaTF+xEgGEb/B8Zt+P1RLBhYl
         e3qkkz/fCWOGrJP+Zyk2nrj1V+1rOfY9lxtUpMjWbdE4tExaPVoBUOb4WQ7yKWbuSyV4
         Uh6zvS+/+V7K7ozFFK4JmzkeWFMfVSOWS8YWzBazLeuoYB23JRd8PY7jRPByYhyYwUWh
         Ds6bwseH7qmD77P4f0JoGkFuGgCqWrrOKDXo3qv3VKiLxFsn7dxLUH1fxcTvpJxvy0K9
         OmvpV5XIl6tdqrCDmeu4N4rFj2ndvQVSxIQX/Rv2c3lH3CyFzerPVL0RJAs9wTv29rWV
         a6ew==
X-Forwarded-Encrypted: i=1; AL+hErFptIq1y6zmiihb68VTtpxVu0xhKqnmX12Ly9p3E7I6ocT0gThTwHwFXAUXTmcDy6FnRvPvHway74dc3g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9INOTeJNh9thW7bQDr8mKntTu6iIYESvYKRh2bokRpREUhy3XI
	olv5NG2OkrKKm6A//wr72oRr7j+9pU8Ru57Q5FFDJOABkSxFz0NphxOlQefOojqlCk2MZQ8IYAc
	ef1zhABiPbgbEBBzL3LFO5sElob6GbDrT+xGEmNUNLJOXoFDIbf65+iyG0Zgobp/2+g==
X-Gm-Gg: AZFdTZdPEELTNkKlirTagh6FUarBgmZpHXJHqeSJhl6fjCvQfddeVXK8DHt4zbvibgn
	qJ8G4fDCDNj0yZle4AoOW5n8ANreLLar7CDhvM0ms29AsV1W1kR3bppZm+IGH2bXrToBFatyLiX
	j7URqLxbiXqm3qtrp3E7guaZzwA4M3sdOLdbw4Kri20tmeLRD7ENR5tn8U0cqiVyerk3HoEgr7U
	BpXZJ9MuCvumBJBJilshoQjY7VT9NFxgcQ1ylOyfVDjJ00OL46BLYSJ3VlwVaK+6oL1PdpohH4T
	zT86EDI3STzHinmwsgcM06kSkQAdkJkw66dEKui7FVC6Qrzz5R6M4iu40NarS+BaBRT/w5Bpqos
	9VY++bE4DbaNs/QJnchdZ2QXgED0ALV7NC+CcV49hTlvCsPJdPkNwUMal2NbObvzyhYTvVQSkgY
	8d8MesOt9UDwVt6r9JVeYhUhNHluoPqAtCmuVmPcfVbJFpXjp79xEGukC/Wp4J96k=
X-Received: by 2002:a05:690c:9a09:b0:8b4:c2c4:bda1 with SMTP id 00721157ae682-8b5205201d7mr141508087b3.67.1796050086711;
        Mon, 30 Nov 2026 06:48:06 -0800 (PST)
X-Received: by 2002:a05:690c:9a09:b0:8b4:c2c4:bda1 with SMTP id 00721157ae682-8b5205201d7mr141507947b3.67.1796050086093;
        Mon, 30 Nov 2026 06:48:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:53 +0100
Subject: [PATCH v5 04/10] device property: provide
 fwnode_property_get_names()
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
Message-Id: <20261130-fwnode-for-each-prop-v5-4-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4357;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=BOKAH6uQnL3Hy3RP009JSojVIdLqIpkazOf//WNib14=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybJWTpCt1/DfQw9m+DvcZMhKoC5I7WrI1vq
 WaOItUaRzeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w5F5EACmObVRy8Yijld18EIfHmoPfVgH+MTebrgfOSRSJKkHh2QlgZGag7UM6Owj69FjvS2IgUG
 8WtNw+N99BrixMElIeCwKSbiCoMBAoSqM52v0IaXLGksRs4bssEEzuOlqAlGC68H51agIz1nc0r
 zzbwskMKKSRCDtD0XzlPSxYjS6Tv3wvxvZG2UFybmfL/yKxprxTsbWrsOqzak3KelfQcZAQpPDc
 1W267KfpFKMaSQGbQTW8AGuRjLUEfKEpy0GSHHhc1029w0xc3o0Y4KTxfmKJ2Hohd6qiYGqbqcS
 jN6JiCH+mm3tFpcBTwcpFxngnAYo/qSOR6hkPDlLw7zhSGvCS1NXB2iLCzxiDs8HKsStpw6NOvn
 kJgFq9GCgPUhfr0s/8hnVFtx1GgSeZ6L6Zaw9H0apfB/cV0c4Zajw3yEbYjzsYsdmayPyLktmrB
 yNC0YSNjPWxiMIYyUIZG86cMA8v7oemk9TClqp7CHiZOCb7fKsRJr2lRhEZnSrSIlL2GGwRM+KS
 DMy2zJm1FVP4CJDOt+h8mNETJavJ0pYxlsEcqdMtpEKebMkiA7+1AWLxOWs7wocN3Ecove27FcX
 C2UZKLU9Ctvmd+QZZNtNfo45S0tfiLOdD7H84nsKQfKzwn4iLvLxgGY1ivuQxYLaOup5SLGOqU5
 vQnVRMU05APV7yw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8ca7 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=kmiii08LN68srmAI8Z0A:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: ZMvSuGIeGYq_u1B6tDq2wSrxHX4ADr12
X-Proofpoint-ORIG-GUID: ZMvSuGIeGYq_u1B6tDq2wSrxHX4ADr12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX6zQ+J/CGRd0i
 Rv8wd+8+K42nB2f16SVoqp901E/NWoKgt//hla6RdVMBGDMAqhnM/4ctAIzh1SO4V1aZfCchITr
 zZ2feebiyedRrcDDNYZRslNkhkYGGnk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXzvpuJkpeT8+x
 ICiArsvcyYgk8DEj8gVYhov+iWKH70LVZ59APCrDwWo+uC1DWNl1+tBxEkl+JkKeG+NiBxNytXP
 jEPFH6v5qRf5Q6Ewy+lDsFQI5sEi/C91biWuH1VvRLew/6V6cUln5LtJJyF/kiDO7xCoDQh+j3n
 L+YmevFIJtLQXxoIIHggauSAEiFQwr1ag569erwx2MtN1rCrudUmu5gORXq6L1U5sb6uyEKDIOw
 EgKJlMNJsxrVfy4FBfiD+voxUxLmWqI3sMaaENncYiLAW7nDSjaPS3W1CE0wa7umANWUOfL49/Y
 jcX17vQcjVTM+CrzB+uOYiCQc1bjb5WV3QbXiOL6xNn3o5csB37RdsIAOPsEWh1BX/Zfz8BjoIe
 A5rI37D5nbOHQkK3yjgCLVuJcYgoIDYX6A2SR6IFGNNBivi1XBPlO0bToRS0zfy42z7ZKGdLFnX
 xKtUdfhqHAQ4X8sXn1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Provide fwnode_property_get_names() - a new fwnode function that allows
callers to retrieve the list of all properties of given firmware node.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/base/property.c  | 80 +++++++++++++++++++++++++++++++++++++++++++++++-
 include/linux/property.h |  1 +
 2 files changed, 80 insertions(+), 1 deletion(-)

diff --git a/drivers/base/property.c b/drivers/base/property.c
index feb9d7e64d63e4800bfa56f935a9a072d6663f0c..0cffe085648f4317ab491db6fc9ae495d597c474 100644
--- a/drivers/base/property.c
+++ b/drivers/base/property.c
@@ -11,11 +11,13 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/export.h>
+#include <linux/minmax.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/property.h>
 #include <linux/phy.h>
 #include <linux/slab.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 #include <linux/types.h>
 
 struct fwnode_handle *__dev_fwnode(struct device *dev)
@@ -542,6 +544,82 @@ int fwnode_property_match_string(const struct fwnode_handle *fwnode,
 }
 EXPORT_SYMBOL_GPL(fwnode_property_match_string);
 
+/**
+ * fwnode_property_get_names - get the list of all properties of this fwnode
+ * @fwnode: Firmware node to get the list of properties for
+ * @props: Pointer to an array of strings. It will contain the address of the
+ *	   string list containing the property names. Must not be NULL.
+ *
+ * The list also includes the properties of the secondary firmware node, if
+ * any. Properties present in both nodes are listed once with the ones from the
+ * primary node taking precedence.
+ *
+ * Return: Number of property names written into *props. If > 0, the caller must
+ *	   free the array with kfree_strarray(). If the node contains no
+ *	   properties or an error occurred, *props is left untouched.
+ *	   %-EINVAL if arguments are not valid
+ *	   %-ENXIO if no suitable firmware interface is present
+ *	   %-ENOMEM if memory allocation failed
+ */
+int fwnode_property_get_names(const struct fwnode_handle *fwnode, char ***props)
+{
+	int ret1, ret2 = -ENXIO, n1, n2, i, j, count;
+	char **prim = NULL, **sec = NULL, **merged;
+
+	if (IS_ERR_OR_NULL(fwnode) || !props)
+		return -EINVAL;
+
+	ret1 = fwnode_call_int_op(fwnode, property_get_names, &prim);
+	if (!IS_ERR_OR_NULL(fwnode->secondary))
+		ret2 = fwnode_call_int_op(fwnode->secondary, property_get_names, &sec);
+
+	if (ret1 == -ENXIO && ret2 == -ENXIO)
+		return -ENXIO;
+
+	n1 = max(ret1, 0);
+	n2 = max(ret2, 0);
+
+	CLASS(strarray, prim_props)(prim, n1);
+	CLASS(strarray, sec_props)(sec, n2);
+
+	if (ret1 < 0 && ret1 != -ENXIO)
+		return ret1;
+
+	if (ret2 < 0 && ret2 != -ENXIO)
+		return ret2;
+
+	if (n1 == 0 && n2 == 0)
+		return 0;
+
+	merged = kcalloc(size_add(n1, n2), sizeof(*merged), GFP_KERNEL);
+	if (!merged)
+		return -ENOMEM;
+
+	/* The strings are now owned by merged, only free the container. */
+	for (i = 0; i < n1; i++) {
+		merged[i] = prim_props.array[i];
+		prim_props.array[i] = NULL;
+	}
+	count = n1;
+
+	/* Properties from the primary node take precedence. */
+	for (i = 0; i < n2; i++) {
+		for (j = 0; j < n1; j++) {
+			if (!strcmp(merged[j], sec_props.array[i]))
+				break;
+		}
+
+		if (j >= n1) {
+			merged[count++] = sec_props.array[i];
+			sec_props.array[i] = NULL;
+		}
+	}
+
+	*props = merged;
+	return count;
+}
+EXPORT_SYMBOL_GPL(fwnode_property_get_names);
+
 /**
  * fwnode_property_match_property_string - find a property string value in an array and return index
  * @fwnode: Firmware node to get the property of
diff --git a/include/linux/property.h b/include/linux/property.h
index 9143fe4f5c05179e595ba875aafbcb006a740824..a70f3c4c087dd85390951da950c3632f89c6cfd1 100644
--- a/include/linux/property.h
+++ b/include/linux/property.h
@@ -77,6 +77,7 @@ int fwnode_property_read_string(const struct fwnode_handle *fwnode,
 				const char *propname, const char **val);
 int fwnode_property_match_string(const struct fwnode_handle *fwnode,
 				 const char *propname, const char *string);
+int fwnode_property_get_names(const struct fwnode_handle *fwnode, char ***props);
 
 bool fwnode_device_is_available(const struct fwnode_handle *fwnode);
 

-- 
2.47.3

