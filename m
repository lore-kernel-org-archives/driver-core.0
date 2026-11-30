Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026464;
	b=fd21RyvhTCGvh6oruLPkYH7k3vHMer6b9Ng+ydZAPbzRO5sT+wIdW6GirEY7XbHfkHrF
	 nsUIGQiexQ8VteeswiVEvbqGYj/QSDrgOR/WO04Wqr3cafXEjFvVHtbUiYGGQPVtoQCrL
	 KclR2VRxcIzHOwCjKDMu0o3tUwoMZYTj786pPo159aWek70bI8Us74k8kEc8R0ecMMOL5
	 gInp2avww7qC1X5J2rYx6v+6TJi64rF2eNVTpvWLV38osqzCiMrSydttgOJoTbrsgpafL
	 l8caxeZv1a0S/yiS2oeWj07DDAKSJFkJhvJO4ODFyN/NxK37YTO6r0x5wZ7oNhc3Srw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
	b=CQ/lH1gr+uFVbFTjtIC3yd9ICZLN5CjgZhb63/fP9wGcHUIP+qAoVfcf3t5kLR6CXs0j
	 uPil4SGyhwWzFPoDfyqidH18zJXPB0TTpt9w9EwucX1v22cQ0NGWIW3sT8vo1bjqUzNtb
	 E9yQwHhIT73Yfrgkstmu6ialk/xEqMZQqlpRshCIgWLnnJEDk15E7AlEFGy7iLRYnLvgT
	 UCiwBsM9A3WVDVCv8gPt2rktUhjkv1WyFq9B1st1DGn1JEawhkMcUWumVywjQILQPS6wo
	 qqvecWHvZjo+yredWeybJ/ShlC+ELADZ4os4MY/zeQBVt6/IFc2AdnWEzJmfuaCu9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g2ba2/3J";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078FE606A320
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 08:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2ba2/3J
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d83so943024285a.3
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 00:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026463; x=1796631263; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
        b=g2ba2/3J6zF+c7yhisVpW5kJ6hDIK2dzk3UShsvkxcmGc1utuxQpxDOzJgYBfOJKDn
         kB168jt3VZEDPutgXOr8SjNW65i2hr2AyavGRfKFseAfEAQmmw/K+CIOz+LPEQNMNI35
         b9IO2/pajxzEbEJfEW+C70N8LKkCjzeZi2diQw19qifkdpbz+rPetIajsVqAnMfvfWxT
         SJcRdwAZ9lx7Dtxs7AjTKNV1Ih3HlHTI7X5YSNAUTg0uP06wIZky+u+9u8Ix4qCp+KJH
         Nvw4oy6NE3+/lslvVCNxlRGUO6tvOnfYbBAL3ZAjZJyFB6cgZB+4lIs8+XOmI7zDkbgX
         +sQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026463; x=1796631263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
        b=UsZr5phQhvAmWR5UnsUnA/XaAqg6b0TVzxZB/DXeOIfsmYSMkQhSdBWnJbzSF7CHRQ
         Pu5J6nBq305qvRyJmZspohcss12wTuQFeDyxrEHMc5KUxMpM4vIJAo9LQlxpK6O6/fTE
         B4ZG4tceTh7gIeXXXZltSvV3FDcy1wt4e/qPVSm1BiZk6PW4ZAfsXfLVhM9ia1slf2/X
         wklNO+cneqJ5O5rWGnHmwL5H/5KieePp/kUkXQSh98HhonT/ZcZhUVKGHxwxD6L0d7TJ
         eitP/vjYwrC75BgqUTI/Ybkk5xOuM91RAb37UOlW6FbKurRCnIwDk4D8+XqKHb6qAdfW
         BGPg==
X-Forwarded-Encrypted: i=1; AL+hErHa/QSVNL/D3TV1aUHU7lw/Bbp4ewyUVsUAR0hkctAx44ia0mF6Uc1l1JvmDzZT8pJpRSYpieTd5Grrzg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9hWukfSxfDSTuFc5jaV9LnOi82JnTvN+sWXFsjb7fyv8j2Knb/
	/01uA6zMPPaK0a31MGEcFJCr1o3dqWVhtOhA32kRjZlD7HxTtd3LC1UL
X-Gm-Gg: AZFdTZfCoyiAxInbXn1EH50OIKTIjNpDvUy2TQBMJVZRP+5nlG3wDSN2+kQqQiMrkvb
	Vd228V7HSU0ACs8/xEDS0RtrSMu1fXTEXkXuqOCPZYQx0CJ8vXtxdd6NKRgiWKWJWgDtlfJaB2X
	zP7qZF/wRm/IG9o8IiqMQEdkOIl/4YS5wZ6KWEV/X7FDM6HYVLCjsUyNJH+0Aij5/2xpz9ak3Om
	BwQmZIhfGk/gQoQE9GGf+6rISnkMSfpYQNjrLIUE3rlvztkMzK78TZJ20VmF4HeLfGc+HkDC71o
	cB7JwKvPLbuClfhVNhpV6ZsqilCEc7fT31a6pshCprx/72eSrqhdh5eoMEQ9h/9DnJmSnuJZp5f
	OT9YhbhPil3lSDHdnUB3qHOMyr0WvU/f/qGUwnTKiUJehVMyt1u1XT1NpPH3/szzqZarMw1I8+m
	xXzw6y+7mDPFDCmhvDKXLmO9FVZzyS2Af99mN/H2oClfntPu62/pBDA0Mpk2IL3mESSPHDqsyhW
	ybbutBH09d6QxooFW3g5O8m8mwSAe0jSxyIFiAcGYBxSJsnMHRbszmdPtxDCANoHpPpcDC+WevA
	6UBhL2LvuzSCz0hTgsEOEX6gi6BYir1r9GFgzIO08dkrbQCyL45rpAmw3q6FLopNPc5JnyAgFyF
	q9g/q0GBzeOy8xu54BMqJj2nCRh9gqUtLeG4KvwWsccUtzg==
X-Received: by 2002:a05:620a:414c:b0:949:2ac0:2a32 with SMTP id af79cd13be357-949ba96e760mr6411915485a.26.1796026462880;
        Mon, 30 Nov 2026 00:14:22 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:22 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 2/2] rust: io: register: implemented overlap flag inside register!
Date: Mon, 30 Nov 2026 03:13:58 -0500
Message-ID: <20261130081359.158313-3-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Added overlap flag inside register parser so it can generate bitfields!
with overlap=false to trigger bitfields check. register! default use
overlap=false but user can still change it back if overlapping is
intended.

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---
 rust/macros/io/register.rs | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/rust/macros/io/register.rs b/rust/macros/io/register.rs
index 420c3ad052..4422095787 100644
--- a/rust/macros/io/register.rs
+++ b/rust/macros/io/register.rs
@@ -23,6 +23,7 @@
     Error,
     Expr,
     Ident,
+    LitBool,
     Path,
     Result,
     Token,
@@ -32,6 +33,7 @@
 
 mod kw {
     syn::custom_keyword!(base);
+    syn::custom_keyword!(overlap);
     syn::custom_keyword!(stride);
 }
 
@@ -67,7 +69,7 @@ struct Reg {
     ty: Type,
     array: Option<RegArrayDef>,
     offset: RegOffset,
-    bitfield: Option<(Type, Group)>,
+    bitfield: Option<(Type, Group, bool)>,
 }
 
 impl Parse for Reg {
@@ -77,7 +79,7 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
         let name = input.parse()?;
 
         let lh = input.lookahead1();
-        let (unique, ty, bitfield_storage) = if lh.peek(Token![:]) {
+        let (unique, ty, bitfield_storage, overlap) = if lh.peek(Token![:]) {
             let _: Token![:] = input.parse()?;
 
             let mut attrs = input.call(Attribute::parse_outer)?;
@@ -89,14 +91,22 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
                 Err(Error::new_spanned(&attrs[0], "unexpected attributes"))?
             }
 
-            (unique, input.parse()?, None)
+            (unique, input.parse()?, None, false)
         } else if lh.peek(token::Paren) {
             let content;
             parenthesized!(content in input);
             let bitfield_storage = Some(content.parse()?);
+            let is_overlap = if content.peek(Token![,]) {
+                let _: Token![,] = content.parse()?;
+                let _: kw::overlap = content.parse()?;
+                let _: Token![=] = content.parse()?;
+                content.parse::<LitBool>()?.value
+            } else {
+                false
+            };
 
             // For bitfields, bitfield macro will generate a type with the same name as `name`.
-            (true, parse_quote!(#name), bitfield_storage)
+            (true, parse_quote!(#name), bitfield_storage, is_overlap)
         } else {
             Err(lh.error())?
         };
@@ -151,7 +161,7 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
             } else {
                 Err(lh.error())?
             };
-            Some((storage, args))
+            Some((storage, args, overlap))
         } else {
             let _: Token![;] = input.parse()?;
             None
@@ -230,13 +240,13 @@ pub(crate) fn register(def: RegDef) -> Result<TokenStream> {
             }
         };
 
-        if let Some((storage, args)) = &bitfield {
+        if let Some((storage, args, is_overlap)) = &bitfield {
             outputs.extend(quote_spanned!(span =>
                 ::kernel::bitfield!(
                     // `#[allow(non_camel_case_types)]` is added since register names typically use
                     // `SCREAMING_CASE`.
                     #[allow(non_camel_case_types)]
-                    #(#attrs)* #vis struct #name(#storage) #args
+                    #(#attrs)* #vis struct #name(#storage, overlap=#is_overlap) #args
                 );
             ));
         }
-- 
2.56.1

