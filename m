Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409349;
	b=Jeinzo/1gFj6kxciDhhjP//ixUXBzUOLGc6Y9V004oPZ9SfQjtPqi44qX0GokYlj+ZOg
	 H6yyhAEp9glT3eaArGsEeNeWN65sWdSNJFf55uUBV6xXZ2KQ4ZC0ka93XzmshU6rjFkPg
	 uUFj1WpC7iacUr3FevW/yd9BRcS/j2h8tYXwut1t0QN4XYUUnh/2Cxf5iU4nStzUS5JoO
	 wFNxTWB0DUByBKMSNiaPjdYVUvPbeuzQD3cOq9vpm2q/GkQw6Mmv503zjgHkl4lJEZEun
	 25RNeL9NZJcaSiiX+mTNiaQi/AjjrKIdR+8TglLCEB7GFq5rkxYfyCF+StegMrgxlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409349;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XGEmIQoRMuuFt4Bk0SpoELG15cvThr6gHcmMdevSbwA=;
	b=fMMBgGtj2IvYPBSMlhBpsm5ahjnrsag/biwS7q9l5OSPYQPdvLNdb7NfOvohgOPM7q0z
	 BFrmTdAe5l9wsaS5PiTqoUN2J9MT41M32i7PhovPNVCFFZMIkvPcOsbBQ5CrA0BVbFeC4
	 AcyDYC/DfvvqUCGlJqyslmbCPpdnIbe+Taio/u09jk/SHzZIjc82tW4d46vHnh9eBn3L1
	 okQV3iiwotJuJnETA7SDBcE4vHN/YGkMt/zkPsU+fakyJP6LdAdP4vgLbQYhE9dtuPBhg
	 VxC8teOx5IwAgT1D3jr2HdMl35CVqXCBJnorKx8NVvPWH4slKWzg+zfHW+NBi/03CQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0XD8sVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955FE606A32C
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0XD8sVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093CC1F00A06
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 18:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796409349;
	bh=XGEmIQoRMuuFt4Bk0SpoELG15cvThr6gHcmMdevSbwA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y0XD8sVme6Curtcjz/ycvRreNsn9yjuzgd2ssLXdm2ghgTFdNjx4JF2sUXu9R83C7
	 P7l+jkFPkYGV+MS+478C6fTJCCxTZj4o35m66z7d2HmL86AQgUzx6XWcPxVBzbazDg
	 mPxkGo2ZSnEmrQSbeQP+MCiT6V9G3alFGWPtl8GHDPX/KVe0xs3DjxQjSbwDjRwuGr
	 xvRQe0QjCSTwQBE7gCXJmJOkRctBmqAY1pOxTiC09DHna8/kJd37oqSmo06kzprfjU
	 QhQmVvHej8eFCl6WjU+RKm5eObKz0s6OPVboZ2KAoqYBsE9jMW9B9ZTAh7mgtb/niF
	 nK3C88/Z44sxQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c14a204305so855215e87.3
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 10:35:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGMK9WodkDN8EB7XimyxqIt32tFgGKD+/h+mEykvodY9FRagvlJVzBdJATLxfB0T2nw9Di02rGPMVdj2g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8pbFi8rqafrQhFZIlmkgRmzjLDW7rOP5NKLfFpgafpPUF0bEIz
	eZ8xGmn9niYxco3NW3OMWQvJtw2SFDPDa4X5hTciEoBYCYnJJZs3DQ9PO/pUxj5V3KvCCR2Ei6i
	/2UixAFnqBsCsAkYLcSN5RPVqlzqxGoY=
X-Received: by 2002:a05:6512:3b23:b0:5c3:182f:bac9 with SMTP id
 2adb3069b0e04-5c385ee868dmr787456e87.0.1796409347574; Fri, 04 Dec 2026
 10:35:47 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-2-7e854fe7aecd@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:35:34 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>
X-Gm-Features: Aa3M54o3STvVJ5pOOY4VT55rx9Tsyd34ByU4feRihlNdWQJ7BqTCo7v9ZF-nvrM
Message-ID: <CAJZ5v0j1CumCEoMUFzo6YJA2R_fO1TRxRg2d==JmYY7z9fBafA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 2/9] ACPI: Introduce IRQ methods for static fwnodes
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Leo Yan <leo.yan@arm.com>, linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:55=E2=80=AFAM Lorenzo Pieralisi <lpieralisi@kerne=
l.org> wrote:
>
> To describe and map GSIs for firmware nodes created out of ACPI static
> table entries in a uniform way later than at static tables parsing time,
> it is required to store GSI data (number, trigger/polarity and name) in
> the ACPI static fwnode for late retrieval.
>
> Define an ACPI static fwnode structure and add to it data that can store
> GSI number/flag/names to describe GSIs and their trigger mode/polarity,
> and implement irq_get()/property_read_string_array() callbacks for static
> fwnodes so that core code can retrieve and map IRQs for ACPI static fwnod=
es
> in standard manner.
>
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: "Rafael J. Wysocki" <rafael@kernel.org>
> ---
>  drivers/acpi/property.c | 41 ++++++++++++++++++++++++++++-
>  include/linux/acpi.h    | 68 +++++++++++++++++++++++++++++++++++++++++++=
------
>  2 files changed, 100 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/acpi/property.c b/drivers/acpi/property.c
> index 8ee5a1f0eb48..4df29c725e44 100644
> --- a/drivers/acpi/property.c
> +++ b/drivers/acpi/property.c
> @@ -1766,7 +1766,46 @@ static int acpi_fwnode_irq_get(const struct fwnode=
_handle *fwnode,
>
>  DECLARE_ACPI_FWNODE_OPS(acpi_device_fwnode_ops);
>  DECLARE_ACPI_FWNODE_OPS(acpi_data_fwnode_ops);
> -const struct fwnode_operations acpi_static_fwnode_ops;
> +
> +static int acpi_static_fwnode_read_string_array(const struct fwnode_hand=
le *fwnode,
> +                                               const char *propname,
> +                                               const char **val, size_t =
nval)
> +{
> +       const struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                               struct acpi_static_fwnode=
, fwnode);
> +       unsigned int i;
> +
> +       if (strcmp(propname, "interrupt-names") || !node->irq_count || !n=
ode->irqs[0].name)
> +               return -EINVAL;
> +
> +       if (!val)
> +               return node->irq_count;
> +
> +       nval =3D min_t(size_t, nval, node->irq_count);
> +
> +       for (i =3D 0; i < nval; i++)
> +               val[i] =3D node->irqs[i].name;
> +
> +       return nval;
> +}
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode, unsig=
ned int index)
> +{
> +       const struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                               struct acpi_static_fwnode=
, fwnode);
> +       const struct acpi_static_irq *irq;
> +
> +       if (index >=3D node->irq_count)
> +               return -ENXIO;
> +
> +       irq =3D &node->irqs[index];
> +       return acpi_register_gsi(NULL, irq->gsi, irq->trigger, irq->polar=
ity);
> +}
> +
> +const struct fwnode_operations acpi_static_fwnode_ops =3D {
> +       .property_read_string_array =3D acpi_static_fwnode_read_string_ar=
ray,
> +       .irq_get =3D acpi_static_fwnode_irq_get,
> +};
>
>  bool is_acpi_device_node(const struct fwnode_handle *fwnode)
>  {
> diff --git a/include/linux/acpi.h b/include/linux/acpi.h
> index 9d3f039ebd94..8a4d218841c2 100644
> --- a/include/linux/acpi.h
> +++ b/include/linux/acpi.h
> @@ -64,17 +64,58 @@ static inline acpi_handle acpi_device_handle(struct a=
cpi_device *adev)
>  #define ACPI_HANDLE_FWNODE(fwnode)     \
>                                 acpi_device_handle(to_acpi_device_node(fw=
node))
>
> -static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> -{
> -       struct fwnode_handle *fwnode;
>
> -       fwnode =3D kzalloc_obj(struct fwnode_handle);
> -       if (!fwnode)
> +struct acpi_static_irq {
> +       u32 gsi;
> +       u8 trigger;
> +       u8 polarity;
> +       const char *name;
> +};
> +
> +struct acpi_static_fwnode {
> +       struct fwnode_handle fwnode;
> +       unsigned int irq_count;
> +       unsigned int nr_irqs;

Or irqs_size.

> +       struct acpi_static_irq irqs[];

And is a __counted_by annotation missing?

> +};
> +
> +int acpi_static_fwnode_irq_get(const struct fwnode_handle *fwnode,
> +                              unsigned int index);
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static_irqs(unsign=
ed int nr_irqs)
> +{
> +       struct acpi_static_fwnode *node;
> +
> +       node =3D kzalloc(struct_size(node, irqs, nr_irqs), GFP_KERNEL);
> +       if (!node)
>                 return NULL;
>
> -       fwnode_init(fwnode, &acpi_static_fwnode_ops);
> +       fwnode_init(&node->fwnode, &acpi_static_fwnode_ops);
> +       node->nr_irqs =3D nr_irqs;
>
> -       return fwnode;
> +       return &node->fwnode;
> +}
> +
> +static inline struct fwnode_handle *acpi_alloc_fwnode_static(void)
> +{
> +       return acpi_alloc_fwnode_static_irqs(0);
> +}
> +
> +static inline void acpi_static_fwnode_add_irq(struct fwnode_handle *fwno=
de,
> +                                             u32 gsi, u8 trigger, u8 pol=
arity,
> +                                             const char *name)
> +{
> +       struct acpi_static_fwnode *node =3D container_of(fwnode,
> +                                         struct acpi_static_fwnode, fwno=
de);
> +       struct acpi_static_irq *irq;
> +
> +       if (WARN_ON(node->irq_count >=3D node->nr_irqs))
> +               return;
> +       irq =3D &node->irqs[node->irq_count++];
> +       irq->gsi =3D gsi;
> +       irq->trigger =3D trigger;
> +       irq->polarity =3D polarity;
> +       irq->name =3D name;
>  }
>
>  static inline void acpi_free_fwnode_static(struct fwnode_handle *fwnode)
> @@ -82,7 +123,7 @@ static inline void acpi_free_fwnode_static(struct fwno=
de_handle *fwnode)
>         if (WARN_ON(!is_acpi_static_node(fwnode)))
>                 return;
>
> -       kfree(fwnode);
> +       kfree(container_of(fwnode, struct acpi_static_fwnode, fwnode));
>  }
>
>  static inline bool has_acpi_companion(struct device *dev)
> @@ -890,6 +931,17 @@ static inline bool is_acpi_device_node(const struct =
fwnode_handle *fwnode)
>         return false;
>  }
>
> +static inline bool is_acpi_static_node(const struct fwnode_handle *fwnod=
e)
> +{
> +       return false;
> +}
> +
> +static inline int acpi_static_fwnode_irq_get(const struct fwnode_handle =
*fwnode,
> +                                            unsigned int index)
> +{
> +       return -ENXIO;
> +}
> +
>  static inline struct acpi_device *to_acpi_device_node(const struct fwnod=
e_handle *fwnode)
>  {
>         return NULL;
>
> --
> 2.53.0
>
