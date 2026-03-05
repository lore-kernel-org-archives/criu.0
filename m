Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667361A01BE
	for <criu@lists.linux.dev>; Thu,  5 Mar 2026 02:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=80.241.56.152
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772677141; cv=none; b=mLM/aqKryNvWPvOTOh/l9Pyjsme6k5+Lay2wUh1bitO2YeoyNffae5n64gXQzlNNOLLQz8nc3VC/t3wRcRw9O6muKEK3Y7xV8aMU8jHcP7GzjbCcOp4tNt2PZfjlkh6lDiPrhiMWr2TmbiroJVuY6mX7D/oLHmTj1rs1TlwcoZY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772677141; c=relaxed/simple;
	bh=hJJDmTqZq5ZgLRgbgOM/ZMkwXYjWGNYKxbGepPCgBsA=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=pCttUUaBzDvLwPZpC9JShYn9+iNH2EyopbbHpofP7xBB3ph1H+GF9SFtnUzqYqzgo+m6mVb34g3K37valxfhJobRHb6l/UCVRdkHusO/86xPcOu7R7BLQOeD/1esxoXoAinRlufNJTJx0O3NYTR1/251tX+CpsZVjOdk1UIw3Qs=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cyphar.com; spf=pass smtp.mailfrom=cyphar.com; dkim=pass (2048-bit key) header.d=cyphar.com header.i=@cyphar.com header.b=VhXJOix2; arc=none smtp.client-ip=80.241.56.152
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cyphar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cyphar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cyphar.com header.i=@cyphar.com header.b="VhXJOix2"
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4fRCrt40l7z9vCt;
	Thu,  5 Mar 2026 03:18:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cyphar.com; s=MBO0001;
	t=1772677134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hjNA/Xf4i9Dcmu5w2Zzmro8ALWG9M6y/4cdp8qwrYTU=;
	b=VhXJOix24vh29ktZsocA2fxhvQclv/PeoHLlo7rCnqj+mq4zwnBRbzocNr5sNIeFTV6x4X
	FfpQKuApHMTS+LYMAx46xCQ8lLZyi+B6DorLpySNl+PpxcF0yXVpM1GXoGzRvitEYn6fQg
	TG7h+awtQ+/z2xQgShv15UhXgKpFIsK7QZKCxwwXHk49Gcv3ad/gjnNPA9Z8Vctu+9wm0x
	lGETQginQaSlIwelOYcSMueKfiTrI43X7FSWmuvJ65PJWs5MUjSL6j33X4c2r1F7wtVEHc
	64ISOoA0zKp6TD7cOn9uj/8aYf9ljq6MfhZVo+xYd8hlDgJctnKVd5l8bu5xnA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of cyphar@cyphar.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=cyphar@cyphar.com
Date: Thu, 5 Mar 2026 13:18:39 +1100
From: Aleksa Sarai <cyphar@cyphar.com>
To: Askar Safin <safinaskar@gmail.com>
Cc: alx@kernel.org, avagin@gmail.com, b.sachdev1904@gmail.com, 
	brauner@kernel.org, criu@lists.linux.dev, jlayton@kernel.org, josef@toxicpanda.com, 
	linux-man@vger.kernel.org, miklos@szeredi.hu, ptikhomirov@virtuozzo.com
Subject: Re: [PATCH v3] man/man2/statmount.2: Document STATMOUNT_BY_FD
Message-ID: <2026-03-05-older-hairy-letdown-remedies-rZxNsK@cyphar.com>
References: <aahG1Mb0oRBEG6sy@devuan>
 <20260305001337.3323169-1-safinaskar@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="wa5c2ht5yrtn7n3a"
Content-Disposition: inline
In-Reply-To: <20260305001337.3323169-1-safinaskar@gmail.com>
X-Rspamd-Queue-Id: 4fRCrt40l7z9vCt


--wa5c2ht5yrtn7n3a
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] man/man2/statmount.2: Document STATMOUNT_BY_FD
MIME-Version: 1.0

On 2026-03-05, Askar Safin <safinaskar@gmail.com> wrote:
> Alejandro Colomar <alx@kernel.org>:
> > Is this the same as a "mount object file descriptor" as describer in
> > fsopen(2)?  If so, we should use the same language, I think.
>=20
> The term "mount object file descriptor" is probably confusing. In fact
> fsmount simply creates detached mount and returns O_PATH fd, referring
> to the root of the new detached mount. (Note: I'm talking about fsmount h=
ere,
> not fsopen.) This fd is similar to what open(O_PATH)
> creates. So probably we should just replace this "mount object file
> descriptor" in fsopen(2) with "O_PATH fd".

No. From the perspective of userspace these are different types of
objects, calling them both O_PATH file descriptors is just more
confusing.

The fact that they are "just" an O_PATH to a root mount in an anonymous
namespace with FMODE_NEED_UNMOUNT is an implementation detail, users
reading the docs will be confused if we start referring to two objects
with different semantics as "O_PATH file descriptors" (especially once
you consider that O_PATH file descriptor semantics are also woefully
under-specified).

> This statmount patch refers to any fd inside mount in question. I. e. any
> fd referring to any file inside the mount. This may include O_PATH descri=
ptors
> and, yes, descriptors returned by fsmount. So, current wording in this
> statmount patch is correct.

I agree.

--=20
Aleksa Sarai
https://www.cyphar.com/

--wa5c2ht5yrtn7n3a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQS2TklVsp+j1GPyqQYol/rSt+lEbwUCaajn/xsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMSwyLDIACgkQKJf60rfpRG/7WgD/Uiyw8w5GNfwxrgEtKnFG
Kskjkpgo0h2sYB1tS61fC3YBAJGIgAtgShqXyGNm7nRYZ2v54DT0I+05nkZUTiYp
ak8H
=mDTQ
-----END PGP SIGNATURE-----

--wa5c2ht5yrtn7n3a--
