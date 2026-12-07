Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635910;
	b=L++fnV2/0/I0ZgIwWkgIXEN2zcZoIJUX4o6CYXy4JizbCQf/Gdcx4ZWrm1K4i+1nLxpj
	 rMfMeeqlW6suKBNrCI6pFvn2VIrtoharMPPINZqD4wce1aVNzGnn7XmwdrGV5c4qmA2Bv
	 mjqoE4WR3r6HjlTt2erupXhofL1RyxYG5uTkfaivdOQS0xDZVhrOFn9hgrhOrTCapPFwU
	 tqq33gwLjGmN0XvzqL+qVKSWdyUo6SVJUzQg1RHQ3sOpvzwU+Pd5RuCjrOyuz67u4tNmr
	 xKdrCb50THHklFtTr7WyrV12mO//lXM97eFJ4Hxh+abnu1x35UTxskrKRY44fefda4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635910;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FxuK05PLRbwy7sNPEJGHahSJXm3txp/yBgs41EN6uSo=;
	b=1iCnbkwtToIx854jz0PqmhMBVhBQ2dDrPer+A1x/80Wepb5KZngL75N2Nh0QHBH0fGTi
	 02kQThpn+G5QbqxKw2GK6Cz06tu28z/0s/qUpfTXbe70KeykQO913gsyALu+BAXXp5ezg
	 06SnjPk2GrdWbtxfv88b6ibyaAj45msUpdlSnzdor3DNI0an/hHw+yAcJiq33QwSXvK7o
	 NZBu8MSltRc/vwDWPhVhIVcTvkuLlIQDUkWOjYb7sAMH6oQXkkN9l55XhFFuPavNUX2KL
	 TlGTjN9iVvOK98JV5d0R6jWZiFOUG31pw66MxxuOZrqW0zPcodFOTaUGDw5F2FjlA4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM3XaqUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C89606A68B;
	Mon,  7 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lM3XaqUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0F01F00A10;
	Mon,  7 Dec 2026 09:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635909;
	bh=FxuK05PLRbwy7sNPEJGHahSJXm3txp/yBgs41EN6uSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lM3XaqUsliRCi0WOqDU9EXXJQN0aUtdiSgGnFSrWqCaYHBFRmYi3yTa0Z3U9BQWUy
	 9DKIZ3wpOYqu/i32KcHoHjuMKXfEkBug7kerOdzWAHlJTFNfAA1MCZf5SHb1aDLP3Q
	 e9Hl+PPVE6HoVC7PUENzmorQP0t0wnjT/Kc4fj8lv5b5GYH7OLb/RqF+fYVex0P/4h
	 dvOejma7fAf15UDp2ddbtalzurl9H7zjIfFmJU/EfWBiNVKfJDgoZ6k7svZXYDcSH9
	 DmacMhvwKdeSDJQa6Sqz+6rgh9UuHOiCTKi2bK/OGD4fX3mwzBavFGafuOTgLlWdcW
	 F4RxAbtYXSpCg==
Date: Mon, 7 Dec 2026 09:31:45 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Wake Liu <wakel@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at
 init
Message-ID: <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205133717.1004788-1-wakel@google.com>

On Sat, Dec 05, 2026 at 01:37:17PM +0000, Wake Liu wrote:
> Currently cpu_smt_set_num_threads() is only called at the end of
> parse_socket() and parse_acpi_topology(). Several initialization paths
> in init_cpu_topology() return without ever calling it, including DT
> systems without a /cpus or /cpus/cpu-map node (such as arm64 virtual
> machines without a DT topology map), early error returns in
> parse_socket() when parse_cluster() fails on a socket node, early error
> returns in parse_acpi_topology() when PPTT is absent or invalid, and
> systems with neither ACPI nor a populated DT.
> 
> In addition, if parse_dt_topology() fails after parse_socket() succeeds
> (for example, when a possible CPU has package_id < 0),
> init_cpu_topology() discards the topology via reset_cpu_topology() but
> leaves SMT control enabled with the discarded max_smt_thread_num.
> 
> When cpu_smt_set_num_threads() is never called on an architecture that
> selects CONFIG_HOTPLUG_SMT (such as arm64), kernel/cpu.c leaves
> cpu_smt_control as CPU_SMT_ENABLED, cpu_smt_max_threads as 0, and
> cpu_smt_num_threads as UINT_MAX. Reading
> /sys/devices/system/cpu/smt/control then hits control_show() and prints
> "-1" instead of "notsupported", violating the sysfs ABI and failing LTP
> sys_cpu_smt01.
> 
> Have parse_acpi_topology() update the file-scope max_smt_thread_num
> instead of a shadowed local variable, reset max_smt_thread_num to 1
> alongside reset_cpu_topology() on any topology parsing error, and call
> cpu_smt_set_num_threads() unconditionally once in init_cpu_topology().
>

I have a series of fixes that addressed a set of issues reported by
sashiko [1]. Let me know they address the issue you are trying to here.

-- 
Regards,
Sudeep

[1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org
