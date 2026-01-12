Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705C0356A11
	for <criu@lists.linux.dev>; Mon, 12 Jan 2026 12:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.128.51
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1768221513; cv=none; b=kNTi03TNi0K4I6h+QFa6cTkT6CPb4cnOYr6HlJmjlU1js3+yPiRSwMC0H5sI5lwbOcsUlSENxw/84gG/KTHhnAscIxziV3LcbzzX4xuCL6Dh4F0XTFaLL1mlVzKjq5orgBFB62N7ttqrzrKHGwI4FnRAjtYVMYB0Fr1LYIKQXI4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1768221513; c=relaxed/simple;
	bh=6nA956yGa0BghtyYESxhz9Ih4PxRdINWeXXn0MESRlE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=J/u9W8aC5TyjK9dcm1nYHALFVSgSMlqzaDw9nMIuVNztBAZxA1Xaje8JoZgBJpLi7X7kJaY9nLFugyx4FeHFzzj12+nEjiK+8eTE07UgZsRemOyOvvd4e6FGtcnnjJgSkstVYzHn3e7F3kM5mRGAZN3O0j5SxU9UjEMrCdmkZi0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=J0tjcxua; arc=none smtp.client-ip=209.85.128.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="J0tjcxua"
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-47774d3536dso44941255e9.0
        for <criu@lists.linux.dev>; Mon, 12 Jan 2026 04:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1768221511; x=1768826311; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
        bh=MJPyM+iSl9+gUHGXGEFui1PKAGNb9Q5bbO0rp//iqF8=;
        b=J0tjcxua1CoRDZOpvaVCzBVmLuoO34m2bRXPdC07PIJdFQF7e6pngiokHiibXhkyPq
         zWhXjseX3IoSXzag8D2HWQ8dNWCqx6/DrGLjNMibY31+0RorIzmIti+LXZkUvtJ98BW/
         jg0DTS8cmnYttl32w6rV7kLZpTn25pNvWkCJzD0/0ki+Rn+JLQ1zHKLvk40NIoWBD5Xm
         L1kxyy8HPIeYyB7YuUwD2YifLPANsc0Sop24kwJLzT0QF5p8LiKUhSgM6xjk00cMKUfz
         QQcqnO8u0iQhsTEJZI86WJ6rUQ8BF6bDUXZJ4C+9MZ8FL/WX0MEissZ0owfttah0OPvk
         5Wjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1768221511; x=1768826311;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=MJPyM+iSl9+gUHGXGEFui1PKAGNb9Q5bbO0rp//iqF8=;
        b=g/58ob55RaFkTJ+lUtXkibo/jr2xCKX77CRMUcUAe5C9S75MfcuAQZJg+r/O46Zl0N
         MHnTawQ57xrSvp9r3qyBD6W/ylLrIvCSo6ubwmlbus++yVFZQ9tN2BxqcqppReF2swOs
         cwRKyAt4LUl1bNCrHAxssyDH9za42clY9o42gAH1//FjTldMLv92Iy8/DT/nWD8FfDHF
         +uyHumkoRCSmXgqP1LntdDjw/5f2XhzWx3BfJUGZtCetG7C8sG+jWfwT7eMp5/RlKQ5u
         tZz+oZZ0O5L+etY9jrBs4gn4XCIsH7Pr98LeHX/IxynxwTYlSBHLW5xJW0uTeMW5raqN
         88wA==
X-Forwarded-Encrypted: i=1; AJvYcCUQE6YmmBMaWALzW4Fk6yNHvU4hMV9DYomlE+FzqUqkVCV87HYRUmvzPMq6Q4AgSpA054Yn@lists.linux.dev
X-Gm-Message-State: AOJu0Yw12mCLij8Al/2b3wpn/hOiFGUh9h/nrUm+2R5ztwutbvgzFo+j
	ge59wpOe5m8PDfxHAo2x69oe5UCocIueBU0TrtISQQ9v2XK/78peMDdJ9LH0lLKP4DY=
X-Gm-Gg: AY/fxX7d8WURhqnu2noFSFwVLXUQjrrl4MQEueRFVyLxeVItGpbgv3w08d7XQppPQy6
	5feghgmkU54L9+1HjUG/uBQ0CK8ekcxl/BKHS5412D4ATHUsjhOUqg49/o74qkv28k1XJNX9Kz9
	ItIqmj5FmQNaV+u88a2cnlAI8eegG9DCVF4AkCJMg/UyDwheiZS0hhm151hOT+m9P5jJ/yoL1UE
	TVx0BfHQ7u7RB4K9kIVUYWAwZIsvQQnXL8w3qHlsnOFM8rXFUFbPk4ou7pfwVtABtKV7XKukQkx
	FK69r1OvjXadk9VuCzHMipYBxk2mvx/89rxYAC68uzKpPXSbT48U0FzjV5DZxd4Umz4CPd54oc0
	D+SDmZVQugQaMvmR98aRWekn8iQlmidfqU7Aspz4DeB+6Bz9hJ6gDxhivdlIGYTisUaUIonE7/Q
	/zqfjJRru/FLqDUcjFfEnNM7PEVgjyo4Q=
X-Google-Smtp-Source: AGHT+IEBX9O7r4RZ13L+NusGM/ZK0yEzZLDAA/V+uZ60+JG+kl3g0xr47hSKM+50E8bFxfdYpRdsWw==
X-Received: by 2002:a05:600c:681b:b0:477:a219:cdc3 with SMTP id 5b1f17b1804b1-47d8486d5e6mr184013565e9.12.1768221510694;
        Mon, 12 Jan 2026 04:38:30 -0800 (PST)
Received: from blackdock.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-432bd5df9afsm40784010f8f.24.2026.01.12.04.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 12 Jan 2026 04:38:30 -0800 (PST)
Date: Mon, 12 Jan 2026 13:38:28 +0100
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>, 
	Mark Brown <broonie@kernel.org>, Max Filippov <jcmvbkbc@gmail.com>
Subject: Re: [PATCH 1/3] binfmt_elf_fdpic: fix AUXV size calculation for
 ELF_HWCAP3 and ELF_HWCAP4
Message-ID: <zt6p77wtnc2rrw3hko3ppl2sruy64fhrz2mhgyahvpjuzitpga@tpjsfhxmwrep>
References: <20260108050748.520792-1-avagin@google.com>
 <20260108050748.520792-2-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="s2pgxkol6rb2nun4"
Content-Disposition: inline
In-Reply-To: <20260108050748.520792-2-avagin@google.com>


--s2pgxkol6rb2nun4
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/3] binfmt_elf_fdpic: fix AUXV size calculation for
 ELF_HWCAP3 and ELF_HWCAP4
MIME-Version: 1.0

On Thu, Jan 08, 2026 at 05:07:46AM +0000, Andrei Vagin <avagin@google.com> =
wrote:
> Commit 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4") added
> support for AT_HWCAP3 and AT_HWCAP4, but it missed updating the AUX
> vector size calculation in create_elf_fdpic_tables() and
> AT_VECTOR_SIZE_BASE in include/linux/auxvec.h.
>=20
> Similar to the fix for ELF_HWCAP2 in commit c6a09e342f8e
> ("binfmt_elf_fdpic: fix AUXV size calculation when ELF_HWCAP2 is defined"=
),
> this omission leads to a mismatch between the reserved space and the
> actual number of AUX entries, eventually triggering a kernel BUG_ON(csp !=
=3D sp).
>=20
> Fix this by incrementing nitems when ELF_HWCAP3 or ELF_HWCAP4 are defined
> and updating AT_VECTOR_SIZE_BASE.
>=20
> Cc: Mark Brown <broonie@kernel.org>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> Fixes: 4e6e8c2b757f ("binfmt_elf: Wire up AT_HWCAP3 at AT_HWCAP4")
> Signed-off-by: Andrei Vagin <avagin@google.com>
> ---
>  fs/binfmt_elf_fdpic.c  | 6 ++++++
>  include/linux/auxvec.h | 2 +-
>  2 files changed, 7 insertions(+), 1 deletion(-)

Good catch.
Reviewed-by: Michal Koutn=FD <mkoutny@suse.com>

--s2pgxkol6rb2nun4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQRCE24Fn/AcRjnLivR+PQLnlNv4CAUCaWTrPhsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMSwyLDIACgkQfj0C55Tb+AgZTQD/fZEPNQXq4wayVRf5UJeP
yCKrUVfm0ZVJbogI5yyUiKsBAPYaPoop6oDIbDmy08Fmb8Y8MICFtI5C8agrNBfO
CYYM
=f8Iv
-----END PGP SIGNATURE-----

--s2pgxkol6rb2nun4--
