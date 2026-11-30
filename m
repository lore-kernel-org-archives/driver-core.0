Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050087;
	b=LdikMEWARPgOvbwv+CQdX09GrpQes9yLB/cAWaMIsBERyH44hKuNE0/K2ryU5flqTkbq
	 Q5k29LEqKdN+GB0etk8yZThAaRaSqkDpEYePj+FWuHyW3bzEwrcxQIDHe7pV0SoUieoKf
	 wwjzHWuzETPHUuhQ0HAbCQEG9JgrvhJX7vsyoLarqyaushGcI+HZIP755iG8679wZboVc
	 XcudlK1/A1EVY6px9W6CwYFoiu5h3/E4jxzXzu0vS6RiXiD0cPn+qHEckxpK4IbgCiyJd
	 5+BqGJC/EgE5dHU3exhro/V085qZLGmNCy68snOHI9y4qSR8PHwUNTzzzVSXN4pQ9Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
	b=LV+jtg6dkb2S+4ZBr0LScfKMiZ0jz8hZYoFJvxC/vuQCeGjJl8LghmlsYtihs579qLw2
	 FGvwJFXJuko33MqfIHMDLvARb/Qgk77/k3mAc4BW6Y590qW027c+xsD2SFNTSiA2wuLIA
	 im9qG6kxtTalMDPp4UsST354985+IHxZ+vdqJLU276uhdQNdoa1g2yG9tRLHUYECDO4IT
	 C940ebeJmcPLJCoCkgNkf591Kt8JzPoNMsn28Gz4TBcJJiQNqk9WoJJ8W5sLdPngxc/n1
	 gALYj/8CHgDcDCCvblhkldbo1vZnM6nPJSaEsn9CCnxN2afIZduK4jSPXv1j43C9nqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSNORL0Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877D6606A6A2
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877D6606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WUK5P5y3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSNORL0Y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD82We3702981
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=; b=WUK5P5y3RR+hjCfb
	4vxMjJx54gw9PjvWh1yNPZYzs+0D6n4FmdVxIpXSOPHT1zhhXtE8QEgm/ZENAAKa
	+euoYrB0PMyWPtvAlB83Xv3DNiPKCpxw2gDrYe6+DKys3qAqGiWZ7CR/xVSpxUcV
	+w8vgVRtPbT7UsgOxLITyloefapM/DF8cl+ZkjRzLmkOcR+kcGmVweWapP7YpfLP
	GNCtck8+jN4aGfsRRNqHJ07+4g1p2GCj1LshjzgUep8+jai7vrpoJci2q2jONJWO
	wf+UwwbzqIOD337NmY9/SI+MKVlWwkvda6dqSOhmZJXy1S3m9NqBv1TVhYjlEvxM
	TP2fag==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyguqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:48:05 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b50256700cso148697427b3.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 06:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050085; x=1796654885; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=NSNORL0Y8GL6ST1/ZzKI2uSdDviqGlFwlaFIKSoWn7dgLo/uP9WdN9Zv/aOxsDstYB
         E/uf7IrIZ9looiuWEQ/T9JKqPQZcHT7ZD5qImCgRWZX62+e3r4ffgLLd46mcWA3nlS3z
         iwEEUhJAhYhJNsXycNnhTonlj1Slcoa8ZNNE/9U4TAniqckcSjc57PUHS8g8h6Tkm+UH
         EV8ZeTm2Sqt2zrI1dvHEM8klHis0kVI1NRUWKbciPU6o5D2UjNFxFjbypTjLBX6Bt6Yu
         64r/pIM6qTVwOA5K7POcFvRb0VrhIAw12YiNqdSzrLvlRqzPbxOl28iQpDCE7mn2Ku6m
         Hq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050085; x=1796654885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxZg8c2Cz//qVnbPlOJ1FgV+cIcIhYnMUtcgwkzh4NI=;
        b=1AJHhcUxPSFpKbMGO8UNNjeI1/ZMRmDmE98CeTk8bn83k9CzQ9Smf8dZmQHOsp5E+M
         eEoVDZ+yjo5oI7Q+JKWAQzlT/aDu3d9Sd1IVGsxPPAMeV74SRLdjMwi6adwJ36CBAgH2
         xdbATMauSPvf1dX9MSNMWEzOfGhlyVZLto8P1ejIUg46oXu5rJd+SmzeYwZQ6IaEoJ2I
         2QxdnEeTJwcD7O+r2h0/TQfDXHaLBu1jZus5AxD5PiBrIauIN5PLn5yYJzJT349cQQci
         apI9eqEBUThECBQw9GABhraF18bXTz9s1eVibKJIBEY4XlE6EiC86JZVFt/78jxYhvVd
         HqCg==
X-Forwarded-Encrypted: i=1; AL+hErH9Kmy0QLgihMHnXfyTAllN5rm7YQi+OiyfEBbUk8j+7h20MFhawTVza0VSj5wlSTWRYJ8C5WSoj1/Odw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Me7+SgGjMH3Fmn+cxvlbH0KvHzd2GPhDp0sql39MQ3Z+VXW6b
	98/g1wWOWlA2JRVYScYeJmMBpw+tSxYfHeyYHnDvWS8csDo0vWMHSQZrIB3dV9ifne6+xAj+d9D
	7VjEGaiQx1tDJSZRBq4RGm6XN5YEZJBHWqE8CStnVlqYkulu1GGIuHDoyAcQLk8VfZA==
X-Gm-Gg: AZFdTZfoK+7jkRtZsAfi3XvOUciKXRBywNdwH4fA3036fm2Vx2GymbcBRdc0NlQ+KoQ
	8cwmBNwjQ6fMkLLmsUOT4XTkrBcdjI30CAmL/CVCSVjKvTqvZFwWfqf3el6bl4zmtb5UPwAquna
	OPow3lBmSOoSw6iPMizthuGzWtVaDrI02T9pYqJ3r10kRDRmw7G0zYGwvGS/kenIEGpTPfK/d75
	to80DUOaKXZihnvzGQ6/MZt9c02jRzIA/mvVRSrIFfJam5MfXUjqNNZGXzwhSb67rQG87ZUG1Ea
	q6JJOOCJr+C0N6URAhMsTJJEsFsAGtPn3mJE9GntisWBd0GvDGsqe5Glk+PG0JxTgTjaQShqDV4
	j9hsvDfgQRY3IETGBgyNtUEMSJ/SChNIja4tmRYhjtg7n+H+lVJQak+N+QD73T9qajFwqdzMYUe
	1Cln78E4wLmFj4XLyV3ocPnG/bcldkJAsvUihkxOodj1dpvkaI2AJeUTKY5ciPhl8=
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408677b3.19.1796050084759;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
X-Received: by 2002:a05:690c:45c2:b0:8b0:a252:77c6 with SMTP id 00721157ae682-8b52042b76fmr97408427b3.19.1796050084335;
        Mon, 30 Nov 2026 06:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:52 +0100
Subject: [PATCH v5 03/10] fwnode: define the property_get_names() operation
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
Message-Id: <20261130-fwnode-for-each-prop-v5-3-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1855;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vlyXEW90tuaHwDARKd4JGB2+R0K81QD4UYSlZBasTXQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYybmt24zafbfGBA9cyRmsI/g1eVnCV6d41N6
 Yqd3flNpIGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmwAKCRAFnS7L/zaE
 w7OzEACbIoDIsBnEiu+KdJj4FEQyvJjau9b/BnkR/kSJSvTun8enPoADQuYVEeZPlmjQVTQoiog
 H53hujtn/6nrfPcvj1hVJSIhlHOU2pnEp0Tp/wwaS+ZHVMrDaXQ4k57oMwzlhf1MV9ROMjIukjG
 ZdD2+xV8A88edlKjo+acTAXIiypYrFkc67HH/0edo4EqARegpdQLOlmOLgoa3mNqvevm+kNDjts
 GMoCDHMGd/XHI4bXUhz99sAqTO9myHp7gb7Kc+iODtxQEkFQpIVO1+db0N6BhPsGAnuZttgvGFD
 ByWtXHnOrWkKPpnzcZRKUlai37UTSnxNgQPSTFh3Ncl+HPq+++pz7c+SMflyZ4JpoXSL1exuh06
 xvVuohtLub+Nx00hJ7uTdlvz1EQhO/xEeAoMA8KexGKsj4lKeSqXu7YFfSYc2kBWdoJrqvsPbHh
 Mq8NMVCcFA8CBr7rVVW3dCD7FLRMwXQNcWquP1j6g4Q5b4hUVOK1bOZmSbiEmFxjhVO1vFaIfYm
 bpKnLYNQHqndMtdqSg0RUp5jLlJRz/6ANI3E+oiTozniSNaZzkeqoTd87wqIBDMo1V4n5cVS2jL
 zHEPOIl4LyZGXc7eoE/5AdEv1jk2VTXtoS2QNaJw2Bl83rgBMy6wt4V1+WG9iYfBOetDJ24VXdu
 w58+LOeFT9XpwVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX8UPf4gYNfWB6
 I6YQVsh700WSgild2MCZ97QAW6pf6MjQ1E/UkyZi5hMQQ3Y+btwN9PylXRqn3uZ6XDYVY5r/Jb4
 PbN9vyB9DOUyGAIiByc85rOQl03UU1WCEQwRBdNl6IUrf0G9FJbFLpWPQc/o8XuAfr+xnIzgNO3
 6KhF8+iL3+QLCon94P9T9JWNISpUw3agzXa32MXA6jTLu+jgpVZxQl8YzgplWxtdFqjWgsVmLOH
 koD03vIe7DKOp26KBNhCgWsVt53O0IJrr/diz+LlKOHXJfEY/SqhtwytZPszaRZBzRO/tYijVrF
 AhuWqNWLAKbgoyhPUCZ7B7Rm4LpGx7crBuZVTSsT0XUZH/4ZUZBmteGzmqFzz/wI+uSyGcsT2Mb
 adP1nl23zWvvubfz3Z5iiSS2hnTn1aA2kq0jMs6MbMvYkdjiyxbz2Lt9pgrihTN23bb/bTKRhHD
 OUs7MDx1yAyCEQrBU0A==
X-Proofpoint-ORIG-GUID: 184UhcU0_X0OgDC_WcJabuvqN-4D14wl
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d8ca5 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=jHVjgif8OWDE08c-SeEA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX8UZyoJPdY6J6
 DWvzAzJbEYrDP/lI+EVzw2Ax0GeVjbgfzH1AP7E4ZTYpKa9/zyEqw8SMvkeiujOU0BamuqKgD7a
 PWBZLdtr8hkTlxnA2nhEuKWClnfvQ9Y=
X-Proofpoint-GUID: 184UhcU0_X0OgDC_WcJabuvqN-4D14wl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Define a new fwnode operation allowing to retrieve the list of all
properties of given firmware node in a dynamically allocated array of
strings.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/fwnode.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/include/linux/fwnode.h b/include/linux/fwnode.h
index a9dcaf7e70765637a0c33af2ae0ac541e15752ad..2d7e0b9245d445d473c7317bd27058abe5750b40 100644
--- a/include/linux/fwnode.h
+++ b/include/linux/fwnode.h
@@ -125,6 +125,13 @@ struct fwnode_reference_args {
  *			     success, a negative error code otherwise.
  * @property_read_string_array: Read an array of string properties. Return zero
  *				on success, a negative error code otherwise.
+ * @property_get_names: Retrieve the list of all properties of this firmware
+ *			node. On success: returns the number of properties and
+ *			sets *props to an array of NULL-terminated strings that
+ *			must be freed by the user with kfree_strarray(). If
+ *			there are no properties, 0 is returned and the props
+ *			pointer is not changed. Returns negative error number on
+ *			failure.
  * @get_name: Return the name of an fwnode.
  * @get_name_prefix: Get a prefix for a node (for printing purposes).
  * @get_parent: Return the parent of an fwnode.
@@ -162,6 +169,8 @@ struct fwnode_operations {
 	(*property_read_string_array)(const struct fwnode_handle *fwnode_handle,
 				      const char *propname, const char **val,
 				      size_t nval);
+	int (*property_get_names)(const struct fwnode_handle *fwnode,
+				  char ***props);
 	const char *(*get_name)(const struct fwnode_handle *fwnode);
 	const char *(*get_name_prefix)(const struct fwnode_handle *fwnode);
 	struct fwnode_handle *(*get_parent)(const struct fwnode_handle *fwnode);

-- 
2.47.3

