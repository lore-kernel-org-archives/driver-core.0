Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584795;
	b=UCdLn/QpfpkKOYNsLvITaI7ZdgKSY7fCdl/Ox/5cANtgiqrQ1Su5sn1hCaPIP/f3li+M
	 Moxpr6ZFVqd7IJtefMBrJzE/sqdpkOx0qqyHDq6N36BxwMYWLc79Uh2G202U1ZvMuHb94
	 4tQncP8kAiT22xaoijcFAsN7/GlHSnQAZctOh6Md3jX78WRpYhd36a9fnIJalWoOq21rB
	 NOj05//B+5ANNsNJJKHCiyULlzoxuKHGvQZUguz+vcENOA1QrFmoGLqFYff1BEmCpJX8M
	 /bT+KVRwPBz0HUDSiOT1jHJsE+dO8Sovb8mZlyRVPINnMdOPMmJQGCzBRxIYJ24f+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZqNjSXtIgr3+JGw1omZQ1rPd0+oMTQuo1+wJmJJsbvI=;
	b=NVloeNQQ/afw4Fciqr0k66RvUCuXnkaEfUre9dvhJAjeCRjsnbNHbPc7pqIUAciN0cL3
	 6ywpwmCvDGYPEZ0bAX9CjkfI4djoVhafOsjzp5mmaJIhfe7BtI6+fQDLD0TbOCculTEpE
	 xEz4OjUaT17guR4Yg/Epw0KSOprmfIvwO4EIjRydlxovZnhW7n3yC+qhhG3SZA6keuK4o
	 c5haPLZLzlhodWaZUuWrFoPVx4W+IEuMdsCzyTC1wJ/CX9IlNzD8q9DpFybXAGULW+cuN
	 Bhl8Mc5UkCLG30z2WKCAp4clRTlGGkPRSEliYYqnqWmAYelXT8eTr/ZIhLPa7evO+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mGR/mx8T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BAD606A31F;
	Tue, 29 Dec 2026 22:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGR/mx8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CADA61F000D9;
	Tue, 29 Dec 2026 22:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584795;
	bh=ZqNjSXtIgr3+JGw1omZQ1rPd0+oMTQuo1+wJmJJsbvI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mGR/mx8ToToeDTtCWncFyGelNtg3RVgwEMr9/14ZReLBLVywfJOqqVcY3dBm97cHl
	 giE02dO3RmvOEyE9g+pJIOBuJ78t+aD+Rb7R5TISarxp1FiLEZqe526NOd5SIRxxwL
	 5kvOx4Z6qFhGyU/WQL719Nb6rk/d1QJayr7AP8muXAKDXwl4Zi5P1pefpzcYKPq4T+
	 C39dHhyD7y+i83fF6UQibeOrbDk7Sz+cRHnnAckxoJoTEQr3hMtazqioD3fgK1S+dx
	 vRCMmXLk3XwG2KrGIUJTL9Kp1LakMa+AcSUEp74u+003Dfa4PJP5kPYtrKoCja0+YX
	 dH4srxhyCK+cA==
Date: Tue, 29 Dec 2026 16:53:13 -0600
From: Rob Herring <robh@kernel.org>
To: Pengfei Zhang <zhangfeionline@gmail.com>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org, zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 2/2] of: Drop the bin_attribute from struct property
Message-ID: <20261229225313.GA3522784-robh@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
 <20261227145312.71222-3-zhangfeionline@gmail.com>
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
In-Reply-To: <20261227145312.71222-3-zhangfeionline@gmail.com>

On Sun, Dec 27, 2026 at 09:53:12AM -0500, Pengfei Zhang wrote:
> Every struct property embeds a struct bin_attribute for its file in
> /sys/firmware/devicetree, which repeats the name, the length and the
> value of the property.
> 
> Use private binary files of sysfs and drop it. struct property goes
> from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC. The name of the
> file is not kept either: to remove the file, try the name of the
> property and then the names that safe_name() may have given it,
> OF_SAFE_NAME_TRIES of them.
> 
> The pointer that identifies a file is the property. The file is gone,
> and all reads of it have returned, before of_remove_property() or
> of_update_property() return, so the pointer is not used after the
> caller frees the property, as pseries does. For that reason the names
> for the removal are allocated with __GFP_NOFAIL.
> 
> Nothing changes for user space. On arm64, with the devicetree of an
> SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
> reserved at boot for the unflattened tree, and the kmalloc caches that
> had the names of the files have 272 KiB less in use.

The same duplication exists for node names. It's worse because there is 
'name' and 'full_name' for without and with the unit-address, 
respectively. I'd like to get rid of all users of 'name' and make them 
store it themselves if they need it (there's a printk format specifier 
to get the string) or have them use full_name instead. But that should 
be indirect because I also want to make the node and property structs 
opaque.

We also store 'name' as a property. We could probably just get rid of 
that (at least on anything but powerpc or sparc) or make it just a 
sysfs attr and not a property.

> 
> Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
> ---
>  drivers/of/kobj.c  | 54 ++++++++++++++++++++++++++++------------------
>  include/linux/of.h |  3 ---
>  2 files changed, 33 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
> index 7f97e28d0..cf12396ae 100644
> --- a/drivers/of/kobj.c
> +++ b/drivers/of/kobj.c
> @@ -26,18 +26,26 @@ static void of_node_release(struct kobject *kobj)
>  }
>  #endif /* CONFIG_OF_DYNAMIC */
>  
> +static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
> +				     char *buf, loff_t offset, size_t count)
> +{
> +	struct property *pp = priv;
> +
> +	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
> +}
> +
> +static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
> +	.read = of_node_property_read,
> +};
> +
>  const struct kobj_type of_node_ktype = {
>  	.release = of_node_release,
> +	.priv_bin_ops = &of_node_priv_bin_ops,
>  };
>  EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
>  
> -static ssize_t of_node_property_read(struct file *filp, struct kobject *kobj,
> -				const struct bin_attribute *bin_attr, char *buf,
> -				loff_t offset, size_t count)
> -{
> -	struct property *pp = container_of(bin_attr, struct property, attr);
> -	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
> -}
> +/* how many names safe_name() tries after the original one */
> +#define OF_SAFE_NAME_TRIES	16

It has never been clear to me when we would ever need more than 
one try...

>  
>  /* always return newly allocated name, caller must free after use */
>  static const char *safe_name(const struct kobject *kobj, const char *orig_name)
> @@ -47,7 +55,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
>  	int i = 0;
>  
>  	/* don't be a hero. After 16 tries give up */
> -	while (i < 16 && (kn = sysfs_get_dirent(kobj->sd, name))) {
> +	while (i < OF_SAFE_NAME_TRIES && (kn = sysfs_get_dirent(kobj->sd, name))) {
>  		sysfs_put(kn);
>  		if (name != orig_name)
>  			kfree(name);
> @@ -67,6 +75,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
>  
>  int __of_add_property_sysfs(struct device_node *np, struct property *pp)
>  {
> +	const char *name;
>  	int rc;
>  
>  	/* Important: Don't leak passwords */
> @@ -78,30 +87,33 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
>  	if (!of_kset || !of_node_is_attached(np))
>  		return 0;
>  
> -	sysfs_bin_attr_init(&pp->attr);
> -	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
> -	if (!pp->attr.attr.name)
> +	name = safe_name(&np->kobj, pp->name);

If we guarantee that child node names are created after properties, then 
we don't need safe_name() here. That's only needed for child node name 
and property name colliding. And we should probably modify the node 
names rather than modifying property names.

> +	if (!name)
>  		return -ENOMEM;
> -	pp->attr.attr.mode = secure ? 0400 : 0444;
> -	pp->attr.size = secure ? 0 : pp->length;
> -	pp->attr.read = of_node_property_read;
>  
> -	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
> +	rc = sysfs_create_priv_bin_file(&np->kobj, name, secure ? 0400 : 0444,
> +					secure ? 0 : pp->length, pp);
> +	kfree(name);
>  	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
>  	return rc;
>  }
>  
>  void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *prop)
>  {
> -	if (!IS_ENABLED(CONFIG_SYSFS))
> -		return;
> +	const char *name;
> +	int i, rc;
>  
> -	/* safe_name() failed, there is no file */
> -	if (!prop->attr.attr.name)
> +	if (!IS_ENABLED(CONFIG_SYSFS))
>  		return;
>  
> -	sysfs_remove_bin_file(&np->kobj, &prop->attr);
> -	kfree(prop->attr.attr.name);
> +	/* The file has the name of the property, unless safe_name() renamed it */
> +	rc = sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
> +	for (i = 1; rc && i <= OF_SAFE_NAME_TRIES; i++) {
> +		/* The file must go, the caller may free the property */
> +		name = kasprintf(GFP_KERNEL | __GFP_NOFAIL, "%s#%i", prop->name, i);
> +		rc = sysfs_remove_priv_bin_file(&np->kobj, name, prop);
> +		kfree(name);
> +	}
>  }
>  
>  void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
> diff --git a/include/linux/of.h b/include/linux/of.h
> index 44d83133a..ae28613c8 100644
> --- a/include/linux/of.h
> +++ b/include/linux/of.h
> @@ -36,9 +36,6 @@ struct property {
>  #if defined(CONFIG_OF_PROMTREE)
>  	unsigned int unique_id;
>  #endif
> -#if defined(CONFIG_OF_KOBJ)
> -	struct bin_attribute attr;
> -#endif
>  };
>  
>  #if defined(CONFIG_SPARC)
> -- 
> 2.47.3
> 
