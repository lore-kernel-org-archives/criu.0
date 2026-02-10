Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59E7341AB8
	for <criu@lists.linux.dev>; Tue, 10 Feb 2026 09:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.221.51
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770716906; cv=none; b=ASHcza+1nD4a3S7gnJeMdywJpB0iHCbrk+hhjPgfSvihsWht1Dtp31whcwgUxJ0Gkea88fkSRNDxIls04bci7N2rrtuEh41/S4p1mRQkTFtUav7opOJ4EQa+VOLTexThj0YbY6Wsadpn/DoDcw6t9Hp7q0PSo66CgeK3xrFkUok=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770716906; c=relaxed/simple;
	bh=JzjL9KmnIvI+N5fZ4VXxWV6Lk6yV/WK6vGyi7HxNWlM=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Z7Evm5ShRUtkVugZJ4ERj85lmb01qV6QZsmAbCQcEsfQomL2m6CZ/GoaY4F3+uDlQHo8g19AkO2gq8BZOECcqI857LctcGbZBd2w6yM863WqNedcrk+/AlMTWMBYdrBF2rXAqORZLkyBnCHLGH34kFEuK3PZO1piI8BXqPbxbfk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com; spf=pass smtp.mailfrom=suse.com; dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b=RcP+GaJj; arc=none smtp.client-ip=209.85.221.51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.b="RcP+GaJj"
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-435f177a8f7so3879957f8f.1
        for <criu@lists.linux.dev>; Tue, 10 Feb 2026 01:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1770716903; x=1771321703; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
        bh=0DlsZoRVip+D7R3X4OfoBB69slLASuqjli/DRTFoTD4=;
        b=RcP+GaJj9QwmGCVcyCePmNQZDlHS3cHZi62df0yMwcyyIM5dQfqXT72Pibsg9L1z2i
         gddWPovWY6nk0dooXDBGKBHzzP698GmZ/FD7Url91q1h4lQEOnzkat+dDvBruhNlVq8n
         GMqzhq07s8Sa2/KTLvusCq8JLjP4PlnDKTz6vDYDWGMHLj5Ti9wuopUi4FIvHCLXg1TA
         uSMfy9pnIc0bABfMWY/c6rVKe4PpExb6oXnz3+Mlwg3iKjvCoyXRDshjcQaF1RgUpQlm
         uZDRTN1KVl1oW1pQgJYaigeHpQBn61OlXog9esrskagxEZnER7rHd+SV74FWwjlVvbVM
         1Jgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770716903; x=1771321703;
        h=in-reply-to:content-disposition:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to;
        bh=0DlsZoRVip+D7R3X4OfoBB69slLASuqjli/DRTFoTD4=;
        b=m7JefJj/8pioTU+POvkVve9sTfNQ+eyL9l6t7jQCwqAu5UqphAg2bELsjAaaKwCRiv
         acbaqz4WorYMAoWqezSScU6v8FggOgOheCW7ZZdNZt8a/P0fp9SQsXA542Whj9cUmxUp
         zdNgY3tq/czwLs0kz4j34Bmt8UJkUJop7Hp6J2TvE7GjSLXhOiR1bMi/g3aqOKAguK6q
         JyazGXmuK4Uc7jlVCFvmrz+pNz8wkvVRSJUVxVTSmI5k6q77iC9QVpezNzAfRn06nl+F
         FFDGA2G3HrIf3qy5kbN+YJg5w19d5qjhwt2jeoTUU8iYGzIp02cXqxGHCtjmlrleT5Rr
         wLQA==
X-Forwarded-Encrypted: i=1; AJvYcCVxazSjZYRHnCKf/1nDftm/zxfHkzMwuWJdfFeMlW48hRHLOeWLjV99Wtm5RvZVQy5butbe@lists.linux.dev
X-Gm-Message-State: AOJu0Yz4qcWBEc1+GKHoYM5hRXxA76wdc56eoJIv3H8ZeWQI9uUZEmgg
	g92xW1C7fqFBeDKa55Wm8JXO+h2y6dRCpAkd6Mkkuv4qcf/tDNQ66Ids8DJJEg+9Bdkwf50Eq0J
	MfZsD
X-Gm-Gg: AZuq6aKoEcizM4+gXnLpn8DmDSU+fe8vB2/vXCjm6dRx89GhMIYllLRUvAU6FKMFLA6
	iJfp8zra0lAyFZsyHLm2I4zUJzzFv2hkExgEua2JBQWJRd8hYOZSTFdFJywv/9c41PSd6f2r08Z
	p5zOwSpGhX7TvhStz0kGv6V7n8/poUyWOxjOhPl7B90l42tpd+GUSCQ3q32Mbtl4cynRNxWq/Hf
	y0PxPBCfzBIax6rGXHGmGQKvQsxGMsGE7KPXznu2Y+jbOOXhkz7PlJEw4YFOkzLEhIrGHfpwfCA
	VgVAOlMB0ENFtaANOiIN/pScPP/g7qtdmQ+as9HcZ9ffw8lL7b6GbhWFPAtlsvUjkcuGepGpYL7
	Q2mE/I6aBlqfkEPbKpdfrPJRRswo+T6OVLEOtr0ZwrRcnguS5hgXw0x1a5Cmk0YWQ0BUsZrpJhh
	yxvhh0RuND5TXAe+pnwsljkP8D8g0GCKzqKNjmgcYWgK64g+2PwAo8Hg==
X-Received: by 2002:a05:6000:40e1:b0:435:e440:f518 with SMTP id ffacd0b85a97d-4362938c570mr22915261f8f.54.1770716903032;
        Tue, 10 Feb 2026 01:48:23 -0800 (PST)
Received: from blackdock.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-437699bc1cdsm18679000f8f.7.2026.02.10.01.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 10 Feb 2026 01:48:22 -0800 (PST)
Date: Tue, 10 Feb 2026 10:48:19 +0100
From: Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>
To: Andrei Vagin <avagin@google.com>
Cc: Kees Cook <kees@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org, criu@lists.linux.dev, Chen Ridong <chenridong@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Eric Biederman <ebiederm@xmission.com>, Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Subject: Re: [PATCH 3/4] mm: synchronize saved_auxv access with arg_lock
Message-ID: <ilki5auwqeipwwolu7zgmj2wn2wd5t4saa5mtazn57egz45xbm@j4rl4bufrs2w>
References: <20260209190605.1564597-1-avagin@google.com>
 <20260209190605.1564597-4-avagin@google.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6mfjdav2fdcypbkr"
Content-Disposition: inline
In-Reply-To: <20260209190605.1564597-4-avagin@google.com>


--6mfjdav2fdcypbkr
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] mm: synchronize saved_auxv access with arg_lock
MIME-Version: 1.0

On Mon, Feb 09, 2026 at 07:06:04PM +0000, Andrei Vagin <avagin@google.com> =
wrote:
> The mm->saved_auxv array stores the auxiliary vector, which can be
> modified via prctl(PR_SET_MM_AUXV) or prctl(PR_SET_MM_MAP). Previously,
> accesses to saved_auxv were not synchronized. This was a intentional
> trade-off, as the vector was only used to provide information to
> userspace via /proc/PID/auxv or prctl(PR_GET_AUXV), and consistency
> between the auxv values left to userspace.
>=20
> With the introduction of hardware capability (HWCAP) inheritance during
> execve, the kernel now relies on the contents of saved_auxv to configure
> the execution environment of new processes.  An unsynchronized read
> during execve could result in a new process inheriting an inconsistent
> set of capabilities if the parent process updates its auxiliary vector
> concurrently.
>=20
> While it is still not strictly required to guarantee the consistency of
> auxv values on the kernel side, doing so is relatively straightforward.
> This change implements synchronization using arg_lock.

(For the clarification, I didn't consider the lack of synchronization a
blocker after your previous explanation. Nevertheless)

Thanks for explicit sync.

One little nit is a missing hunk like below.


--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1205,11 +1205,10 @@ struct mm_struct {
                spinlock_t arg_lock; /* protect the below fields */

                unsigned long start_code, end_code, start_data, end_data;
                unsigned long start_brk, brk, start_stack;
                unsigned long arg_start, arg_end, env_start, env_end;
-
                unsigned long saved_auxv[AT_VECTOR_SIZE]; /* for /proc/PID/=
auxv */

 #ifdef CONFIG_ARCH_HAS_ELF_CORE_EFLAGS
                /* the ABI-related flags from the ELF header. Used for core=
 dump */
                unsigned long saved_e_flags;



>=20
> Signed-off-by: Andrei Vagin <avagin@google.com>
> ---
>  fs/exec.c      |  8 ++++++--
>  fs/proc/base.c | 12 +++++++++---
>  kernel/fork.c  |  7 ++++++-
>  kernel/sys.c   | 29 ++++++++++++++---------------
>  4 files changed, 35 insertions(+), 21 deletions(-)

I can say
Reviewed-by: Michal Koutn=FD <mkoutny@suse.com>

--6mfjdav2fdcypbkr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJEEABYKADkWIQRCE24Fn/AcRjnLivR+PQLnlNv4CAUCaYr+3xsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMSwyLDIACgkQfj0C55Tb+Ahy5AD6AjG6/lGRDcame2K5XvP7
OVrWBpsfcwrnZvTHPoeV5UEBAKfBhTRrU7E6giMU6hZF3QDs2zNto4n4tSR+Kbn1
4ecB
=sc7Y
-----END PGP SIGNATURE-----

--6mfjdav2fdcypbkr--
