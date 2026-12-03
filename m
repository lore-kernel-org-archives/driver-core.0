Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291072;
	b=MiOaWgi5gVFo8Non1bPrqHaPWwsFBt0OjeUuql92hZFRGbn7hQHCbZoemekBEij0lLwK
	 OX0eUaj1S+BH8U4VL0hbJbwrFBkxg0zjMXPbAqWGNlbHE7lJNpPTQvbzg08/cDazzJQO8
	 31wCam5OW7X1DtteVxJKHlVeFAt9QaKSBv9T/+sYl3I1K2vZcxg6nK5AH96MHI5JXctj4
	 9iRt9vob8Nfi7//h4oRNCxZ7Hz+LVusdov5fq6ov7anSd976anPOdoAeDc4eq+sVAXA5p
	 pRor7JUpHUOBRz8FfDmO8qAgOYmmysA+uqwiuyas6rLX3NHWl6oCexQoixFKdgupiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
	b=1r6n34rcco6Hc28j7o+DcMorBOOgyxYsTYoBLIIv4JMcJj2l9tvVgilT01FGWj1HdY/y
	 ol7bGozON9fdJcTrsKPfpn0tyCcLSzrieDtSWqGZeaio0hyRQmgL1LEqW0XU2112G6Z+D
	 VgBvOxmpA0/YyeSAwRR8Ptzr2OtJ3zxF+Os7iUUKFAtVJxRgKL9HY0TkIgZ2T1nLDonQa
	 q1t2Kx//Z8G6hMbohsjtTBoazD0rXYIurq2avgLZsPk/exujjDElb+jvj56fUbMBInSq7
	 glKpvr2WcT3eLIivIW9rMU5O8Ytv9hdL8z756Cknh6Wr0EQQEP8KeWmOISHl53nFbVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=StYU2Bk9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43D4606A32D
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 09:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHhbawU0;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=StYU2Bk9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k13O4058644
	for <driver-core@lists.linux.dev>; Thu, 3 Dec 2026 09:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=; b=pHhbawU0OaPymZV6
	pvc+iOoJhxcsAM34JC1AHqLmbO4G18wLgy+ZwiCtpHWTPnDh40EKVTnqaU2yBSp5
	M2ogOCtkmduaCEXMbbQHBBbmDudy15E4LpjyZwkPbLHZPASqKA8bYNehjtTDUDw3
	tfnSdsf1dHma4uidS5AKLFVziUGk30Vob0exkpfO7pWHCRWk3q+xlLk46zLH8x2M
	vtU08ZEkwIftad3ZaexSrlNIUT0waA2hSwbnZ7O7cbHfIKXfOwz+oxQ+/Puz3xyM
	cPS+EqTFYo5z95pbfXz99fZClbO7jsNYmvbumVuGt+5OYycjnRsOF3+D63NLj8Uo
	MF2B+A==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgwsq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 09:44:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde00369ef5so8636682a12.3
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291070; x=1796895870; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=StYU2Bk9EPnh3JDW2hChnahTRC4E9K0mdynW4bSoiQHjwczFPMCI+GpiclGg6Zn5Fu
         sJa/CHAmQjllHrlcy2RyikySpmedBHOe2X7SXJNekZmnF8V0ama4hEIWzk9KFEsKiies
         qN6eHXriqvLI92bBuAIKPSXF8GmduBJWv1mWeHGiGdLa/7JSMWCc1XkqXZIhjdCwoYrH
         orRDS+/PuC0ABpIj/+htp7m/TnPHf3KjqPSbob/Gza29aGBmhNcMxnjrP7WzGiHJeAhD
         HSS2g2gp2stXOEsb9Xekl5b8CckhShnzMg55T9/TpThqbKDW0M0Ar62WDEikT06bpxwh
         wfHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291070; x=1796895870;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Lzu3vxofBs7UXaMwqkJo7GtAJiZOdbJE4yB+PPP+rg=;
        b=Uwzg410raau6ZV7sPdjyCiaOtsYLB5nOQp+GO/eB+zBmTaMjwQ1S5WhwJtQF0+BuGL
         WZI/83+dIAhIjAlxANbt8RFV9u87jtZ1sQB5Q+t2dUWTtS0ZC1XqVb3UiXzWwP+b+FTY
         91mfdTwRDc1cXx3P8icmySVH1ykv3DNP8VfKqE13NNl9BQmatIXDgs8SfXkV7Gh0k/Lw
         sIUvlLx4N9146cQiVnHyWOxEeFASeloAJzuJvZX0/KhObNRHUx6K6qCbV2DNJqx1A7AF
         Vu/wD2YIgnFecjA8VaNTyuTlhq6m8xxpDgpKYoaavMc+3KTCYlDNiYAwnhbXJ1SWGYm5
         N3QA==
X-Forwarded-Encrypted: i=1; AL+hErFPJzA73yWNV02h7+in3mK4OJ21Dtk4l4IjJ+irIgyH67u/uQHaZyEQTcVG3GTXZ4jz3Z6NdDGuN5GqJg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9WBxSX7umObql3SpCVB8x+ATB/nzq2LSAF7cCDcZku7dNIdZkR
	DjQEMx3mL0Dgh4lZZPSkwP63VQm+KbcTV+J6NFBVRfvhmt9PviFpSgs8J4OrVE0FoIx8aGar9Yo
	HmH42OrA9a1vReTEsjQ+Su2ui3AGRsO9Tt1sIw5P/BE3S3Y/Xq9E/mOJhVcvkf0yUUA==
X-Gm-Gg: AZFdTZdpQcZ44J9pUcW0SludB2HLB8Ddj6A4fjzxqPACjCMrpL4esHWVz+IBrLD1hY0
	sxIQiw5IHU4OmgDC5jafB+nki9az1RNvi62N6TFgne6hYo0SOJ4Nv3cUrw8BzgKwgkVqckA79DD
	uXuokuIVoEyKgVk175aT/dplinaBl2e1yudBQXoChC4USoXnj9ys13fUy/39fdC8MIHf0PXTtwJ
	iAi4FByZ1iflR0E5GPYT62/h7kgcyfnDy9LIFg7vhvQErAYurUyYg+IoJP2ILV6FhPtVPH+aGWn
	V2unC8tFAqo/quh3eadjAshvn1Fm63zg6NOVW9RV97zxhI/uF+C+CKV6jaDHi751Z1I5uQCTi7k
	2uwdpAq3Vh77TTWvAXzQ2PAxqER7nfx4HQP4E9Yy+5tk68WE7KBv25VA7f5ixLRtJvWWZ3A6qCd
	TmeNDhnWDVQqQdIF5J/FdqnB5G/E9JxCZ/V72NJsG5z4uqULX/GodupMt/f5GwEw==
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481405637.63.1796291070027;
        Thu, 03 Dec 2026 01:44:30 -0800 (PST)
X-Received: by 2002:a05:6300:48:b0:3dd:a195:dd5d with SMTP id adf61e73a8af0-4014ed36da8mr49481383637.63.1796291069541;
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm23148884b3a.48.2026.12.03.01.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:44:29 -0800 (PST)
Date: Thu, 3 Dec 2026 15:14:23 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Jie Zhan <zhanjie9@hisilicon.com>,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        linux-pm@vger.kernel.org,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Oleg Keri <okerixx@gmail.com>, Pierre Gondois <pierre.gondois@arm.com>
Subject: Re: [PATCH v3 2/2] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <axE598OjK7S4C3r-@hu-anancv-blr.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
 <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
 <auhMD2-5FD4BqImG@vireshk-B250M-D3H>
 <avRiWsxCEAuBouBZ@hu-anancv-blr.qualcomm.com>
 <avwtsmp7Mqacbbtl@vireshk-B250M-D3H>
 <av2aFWw3kh11U68A@hu-anancv-blr.qualcomm.com>
 <av5_zDI4bg28H_6e@vireshk-B250M-D3H>
 <6d6a84bf-29bd-47c7-9243-ab0b9e2d7f32@arm.com>
 <awQT59OrWPyMzxtc@hu-anancv-blr.qualcomm.com>
 <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e78bdcde-9a06-47b9-afd7-e03ee10b395a@arm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXzMyrBjR4gFRt
 9F4cXSm9wOT2N1NtlLoRsQHnP63fjBX1rhxqPlTPxowl9RXY3MTMtBz5WuwnmKIx3XcNcdG/Oiq
 DE487/1E2wDqZFGR/o+oJpj96T9LHrpEMIYjjghNL0I/t94N5qPl2cTH5RoST2wVcxIByXEsCtO
 X1Izz5DSCVGD6tcFRBqwTvAcW6/FCqn7JEr+ebOSSomDiHy1T1bk3SCiHts3ms7RE3r9SUKxT5q
 WJ3iJNt1EyEoYg1vpuYaJHyiNaXMb/iOXMrrkUF7Wi1hsjHcMkF4nrFJzqfjQkfhmzWi6TmY8LR
 Zd+bND6/TbzDLYK6hwzt2q1mLgWsNorq1FOYXC9w75C9VABOPv5jxVr50huw+jVBcg5oQPuZDPU
 V6zXK7mu+Cj7L+D7Ws9V4Pcl7700QgzDIFjYp7yFh3knivQygOOn0lBwT8VDtXM6rmOm6y2SW8f
 tcF1hw3C/W87o6gxPUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX8OutFdSbVv6G
 Aizv6i3j9YeZcy1yE+JSx6k8DThhXbUwnJEhcFc2JadY5L61uIgbkl0SbtrAJ40NQj8YO8yV6WT
 Unz5CYoNk1gX4VQEMDJgR8D7kt0/L9I=
X-Proofpoint-GUID: U9bgJM0-pIkthGdO4wxBg1nOvfL4gYl2
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1139fe cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=YeO3FH16Vq74731-bJ0A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: U9bgJM0-pIkthGdO4wxBg1nOvfL4gYl2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Mon, Nov 23, 2026 at 05:31:56PM +0100, Pierre Gondois wrote:
[snip]
> > > B. The new CPPC spec [1]
> > > The nominal freq. will be writeable in the future, so some additional
> > > synchronization will be required.
> > > 
> > > ------------
> > > This patchset adds a cpuinfomax_base_freq field. Maybe we should also
> > > add a cpuinfo.max_boost_freq field to make it clearer when someone
> > > wants to get the max hardware freq. If we find a way to know when
> > > cpuinfo.max_boost_freq is a synthetic value, this would allow to
> > > solve [A].
> > The idea was exactly this when I went this route of calculating these
> > values separately. The previous revision was doing precisely this,
> > by adding a cpuinfo.max_table_freq field (fun fact, the initial name I
> > has was max_boost_freq itself, which I later changed to max_table_freq
> > because not everything is always boost capable :p). But the general
> > consensus was that, including the reviews from Rafael, we don't need a
> > new field added to track this value. And even for the max_base_freq
> > field the current revision is using, the general opinion seems to be
> > that we don't necessarily need such a field. Now, I am personally of the
> > opinion that adding these two fields (and calculating and storing them
> > once as you already mentioned) will make the calculations infinitely
> > simpler. What route should we really go?
> 
> I also agree, but also Rafael pointed out that this could work without
> new fields [1]. Maybe there will be new elements in this thread
> and the direction will change (or not).

What do you think, Rafael? Should we stick with not adding any new fields,
or does it make more sense to add them in light of the new discussions?

> [1] https://lore.kernel.org/all/CAJZ5v0i_QYa-LcrK1U1VZjZZiJ3d-9hPbMdBbaGoqMds0BAU6w@mail.gmail.com/
> 
> > 
> > > The new CPPC nominal freq. should always be lower than the initial
> > > ospm_nominal_freq field [1]. So an additional (struct freq_qos_request)
> > > for the nominal (i.e. max_base_freq) frequency might be nice to have
> > > aswell.
> > That sounds like a good enhancement, but I'd prefer to work on that later
> > once the current issues are solved, these are bugs causing some decent
> > damage afterall. But LMK if having that also is quite important at this
> > point.
> > 
> > > ------------
> > > Short summary:
> > > The patchset should fix the bugs, but IMO it is still not really clear
> > > which max freq. is stored cpuinfo.max_freq.
> > > I think we would benefit from also:
> > > - adding a cpuinfo.max_boost_freq
> > > - adding a (struct freq_qos_request) for the nominal freq.
> > > - use cpuinfo.max_[base|boost]_freq wherever needed, to simplify
> > >    the .set_boost() callbacks for instance.
> > > 
> > > but this might be out of scope if the goal is just to fix the bugs.
> > Thanks a lot for being detailed, Pierre. The direction I have taken for
> > this series is exactly this, sans the additional qos request for the max
> > base freq. As you have pointed out, the current goal is to get at least
> > the bugs fixed. So having the maintainers make a call on what is the
> > direction we want to take in general will be a lot of help. What do you
> > all think, Viresh, Rafael, and Pierre?

Best,
Ananthu
