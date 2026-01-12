Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0FF33EAF8
	for <criu@lists.linux.dev>; Mon, 12 Jan 2026 12:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.221.52
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1768222012; cv=none; b=oiioTqS5epO3rt6GArv+jFA/ieAm3SM1ESnrGwulAf3KTWx8DAW2zx3zb5Pc2S38cdYdosT2lGsSmbEa2oVAKnL4dJpliU+zEQBJyuNrW448lfmqmFACs4E2D6GdCMBrAVEestyZQ85xg7/kxpKpbD2iTBuWw26utQQJipRpBmI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1768222012; c=relaxed/simple;
	bh=9m4Fl2k9KQWJbcfOAq3Cu2yoH//35FVnMui0yhZmKPs=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=D4+N9s1HaMshi92q+abMfvyZRl0PlcjSFwbKhr/HwQlvlHlr2/WywEVhT9VXbOuBTHgssFzh6i/ibPJR1lzikoE2vpUyzbiOBe+WGt/thA5Aa71Rdt7SaO2tlQkG29ZIAh01huIiiHwBTUkLuQRIXakSOJzgX9QJOZYJHARg+xA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=gb1TadHg; arc=none smtp.client-ip=209.85.221.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="gb1TadHg"
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4308d81fdf6so3249925f8f.2
        for <criu@lists.linux.dev>; Mon, 12 Jan 2026 04:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1768222006; x=1768826806; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
        bh=bJfksYBMf04F9YsRSch9TVJyappZDo9nWWGjONWbc7U=;
        b=gb1TadHgnXL4eVmvU/PEM+VQtjv8FIRBHNY47+nfOjZ3QzirjXHl6w28F7uBNuW1nE
         Esymo+3MCFozggJ9iE9XVG07rBGfTYa/wlS2z6S6bMJ4stDkUsiYEvSbxRBvwILKzCdi
         CVD8nDfJ02++5ntzBzEV+nrYEajvYoe7YzVs0YhoACQ6L59ZpuiJC04HWPGhb3JWCogw
         EqYKiNE4RLL+IJC8a26/w9D97cyqoZB0aqASwUhmdBFM7DAnhYPGiKWpgj62wUL5Vjig
         dIfMrZUiIQpP9DvCRJy7cpca1yuT2yAp/OMnHs1Epxf8djUj5kRB85i3XjNbG9takSH6
         P+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1768222006; x=1768826806;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=bJfksYBMf04F9YsRSch9TVJyappZDo9nWWGjONWbc7U=;
        b=gOTxJlVIrlwok2kIEgRhOVTM00aq1wsnVTG5ol8xYuK5cxtq8iR5lZSGmgyfoowRfp
         sj4qIBrhX78WvezoizcBNYti/76uaQRfOrkZ70JnLE4itbcnASVDIyRsZX2KjJHiGRDm
         RsUeYWR8jJoDsgMEIVYRvrXN+XbZSkqXDVRmaGKJvsGJ6B5JryRujnfffA6Ma7FNL2vQ
         WuRgAZcjBBUYKQ1eanlYwVn3GY/C7+9tRgalaTvnLAPgetzxTvA4yRKFMAKjk+r28ybW
         tvz7icUART78134mH5o++BHsMFBfaJhKlYk0VUsPnHwPSo4bBnRHOU03iWoS7wH7riVH
         gQVQ==
X-Forwarded-Encrypted: i=1; AJvYcCUITc1ZwvTOzcM8/lwy60tjyBPXuHTFNe6s+GkUSbCZ0ozMQZDzHFwnNcx67WC+Csj3zD56@lists.linux.dev
X-Gm-Message-State: AOJu0YxndYyKaWyhCirAGhBHOintUku7bCiSC/KL53fE7CwsaXKFltXR
	WvuyM6AD4piKwIvaF/XR5oHMpeDaG87NjAgcMz6jtuCALdNLOoKcHItXVG2ZwP0UuGU=
X-Gm-Gg: AY/fxX4RCciCOEOys+cE06ndxanQ6EeglLh9bLoRamxKsJkGAEz5cxNOeKAT9J9xXEe
	MT1ZTRM50oCff7pgfQwCvVIjxKRp0bMFR7BUsFdhbUGO8Wq0/Y1XzXYMQZx3yaOuC+nSXdijFaO
	PHmf2Z7Y/n5Z9IFpUbiTdmS70lbpVufB9vckLBNHLB03YEgJAqGN5rh+4P6Fsm8AfzQLZHzEhJO
	vivdGduL7q3+0yim4Kl460l2v6VA/mfn2OosPvqopFOuV1HimDo7isQu0gURDQ9wsnMp/uh7YKK
	vLhwXsMy8/FzhbrZRVcjfMKVd0D18ZSgUCHTJiKzVxW4OaRIRq74H1tNaIedURFe3jdF2xVaUOB
	59e+XtKQO/ixh667UMPkCwVMpC4PubP0hMrmLt2eKtciKNgkz39qwx93+MT3jy6Xd3rbvfUmjRx
	U926x4PxT+Yhc8I/Oset32DIIM+PgL+DI=
X-Google-Smtp-Source: AGHT+IH2IebLAKFKxY8Uvt4jUIFFT+Ij8Y6D7r7fSKRO8YCnnaSQ8GLFJdjyy1UaUIlKGcgUiTElog==
X-Received: by 2002:a05:6000:26c4:b0:430:96bd:411b with SMTP id ffacd0b85a97d-432c3775a8cmr21299946f8f.58.1768222006097;
        Mon, 12 Jan 2026 04:46:46 -0800 (PST)
Received: from blackdock.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-432bd0dacd1sm37877453f8f.4.2026.01.12.04.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 12 Jan 2026 04:46:45 -0800 (PST)
Date: Mon, 12 Jan 2026 13:46:44 +0100
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, criu@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Subject: Re: [PATCH 2/3] exec: inherit HWCAPs from the parent process
Message-ID: <wfl47fj3l4xhffrwuqfn5pgtrrn3s64lxxodnz5forx7d4x443@spsi3sx33lnf>
References: <20260108050748.520792-1-avagin@google.com>
 <20260108050748.520792-3-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="o7rqwh4s3kscjtie"
Content-Disposition: inline
In-Reply-To: <20260108050748.520792-3-avagin@google.com>


--o7rqwh4s3kscjtie
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/3] exec: inherit HWCAPs from the parent process
MIME-Version: 1.0

On Thu, Jan 08, 2026 at 05:07:47AM +0000, Andrei Vagin <avagin@google.com> =
wrote:
> @@ -1780,6 +1791,50 @@ static int bprm_execve(struct linux_binprm *bprm)
>  	return retval;
>  }
> =20
> +static void inherit_hwcap(struct linux_binprm *bprm)
> +{
> +	int i, n;
> +
> +#ifdef ELF_HWCAP4
> +	n =3D 4;
> +#elif defined(ELF_HWCAP3)
> +	n =3D 3;
> +#elif defined(ELF_HWCAP2)
> +	n =3D 2;
> +#else
> +	n =3D 1;
> +#endif

Is it guaranteed that HWCAP n+1 exists only when n does?
(To make this work.)

> +
> +	for (i =3D 0; n && i < AT_VECTOR_SIZE; i +=3D 2) {
> +		long val =3D current->mm->saved_auxv[i + 1];
> +
> +		switch (current->mm->saved_auxv[i]) {
> +		case AT_HWCAP:
> +			bprm->hwcap =3D val & ELF_HWCAP;
> +			break;
> +#ifdef ELF_HWCAP2
> +		case AT_HWCAP2:
> +			bprm->hwcap2 =3D val & ELF_HWCAP2;
> +			break;
> +#endif
> +#ifdef ELF_HWCAP3
> +		case AT_HWCAP3:
> +			bprm->hwcap3 =3D val & ELF_HWCAP3;
> +			break;
> +#endif
> +#ifdef ELF_HWCAP4
> +		case AT_HWCAP4:
> +			bprm->hwcap4 =3D val & ELF_HWCAP4;
> +			break;
> +#endif
> +		default:
> +			continue;
> +		}
> +		n--;
> +	}
> +	mm_flags_set(MMF_USER_HWCAP, bprm->mm);

Will this work when mm->saved_auxv isn't set by the prctl (it is
zeroes?)?

Thanks,
Michal

--o7rqwh4s3kscjtie
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQRCE24Fn/AcRjnLivR+PQLnlNv4CAUCaWTtMRsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMSwyLDIACgkQfj0C55Tb+AisSAEA3jOw1q2q7fyDcfOoeTcd
ydeYIa3MJ59Bw5P1NbVJP0YA/0e1/9IiJ/h7y8JbPASpknLbuJY7oLSlA/zl9MUy
MJQF
=Iqi6
-----END PGP SIGNATURE-----

--o7rqwh4s3kscjtie--
